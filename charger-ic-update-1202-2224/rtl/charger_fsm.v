// ============================================================================
// charger_fsm.v  --  Charge-control state machine, 18650 charger IC
//                    SCL 0.8 um CP8D, 5 V digital, slow clock ~4.096 kHz
//
// Port list rev. 2 Dec 2026 (rev 2b: one reset process, for SCL's Yosys script):
//   * temp_ok_a  -> temp_hot_a + temp_cold_a  (temp_ok = ~(hot | cold),
//                   combined BEFORE the synchronizer, no extra flops)
//   * chrg_led / stdby_led -> active-low chrg_n / stdby_n (push-pull OTPD02
//                   pad pulls the pin low to light an LED tied to VBUS)
//   * i_full and state_o removed (i_full == ~sel_trk, unused)
//
// The FSM does NOT regulate. CC / CV / thermal regulation is analog.
// It only picks the charge phase from comparator outputs:
//
//   States: OFF=00  TRICKLE=01  CHARGE=10  DONE=11   (no safety timer)
//
//   en = uvlo_ok & vin_gt_bat & ce & temp_ok
//   OFF     -> TRICKLE : en &  bat_low
//   OFF     -> CHARGE  : en & ~bat_low
//   TRICKLE -> CHARGE  : en & ~bat_low
//   CHARGE  -> DONE    : en & term   (I < C/10 for TERM_CYCLES clocks, CHARGE only)
//   DONE    -> CHARGE  : en & bat_rech  (BAT < 4.05 V)
//   any     -> OFF     : ~en
//
// Asynchronous comparator inputs -> 2-FF synchronizers (reset value 0 = safe).
// Outputs come straight from flops (or one inverter after a flop): no decode
// glitches on TRICKLE->CHARGE (01->10).
// rst_n: async assert, synchronous release (2-FF reset synchronizer).
// After reset: chg_en=0, sel_trk=0, q2_on=0, chrg_n=1, stdby_n=1 (all off).
//
// Flops: 12 sync + 2 reset sync + 2 state + 3 output + 4 filter = 23
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module charger_fsm #(
    parameter integer TERM_CYCLES = 8,   // ~2 ms C/10 deglitch at 4.096 kHz
    parameter integer TERM_W      = 4    // width able to hold TERM_CYCLES
) (
    input  wire clk,           // slow clock from CLK pad (buffer with CDRI00)
    input  wire rst_n,         // RST_N pad, active low

    // Comparator / pin inputs: asynchronous, active high
    input  wire ce_a,          // chip enable (IPSH00 Schmitt pad)
    input  wire uvlo_ok_a,     // VBUS > ~3.95 V                 (analog net uvlo_ok)
    input  wire vin_gt_bat_a,  // VBUS > BAT + ~100 mV           (analog net vin_gt_bat)
    input  wire temp_hot_a,    // NTC: cell too hot              (analog net temp_hot)
    input  wire temp_cold_a,   // NTC: cell too cold             (analog net temp_cold)
    input  wire bat_low_a,     // BAT < 2.9 V                    (analog net cmp_trk)
    input  wire bat_rech_a,    // BAT < 4.05 V                   (analog net cmp_rech)
    input  wire i_lt_c10_a,    // I < 50 mA (sense amp < 0.1 V)  (analog net cmp_c10)

    // Control outputs to the analog front end
    output reg  chg_en,        // 1: Q1 loop may regulate. Drives analog en AND offn
    output reg  sel_trk,       // 1: trickle current target (50 mA)
    output wire q2_on,         // 1: turn back-to-back Q2 on        (analog net q2on)

    // LED outputs to OTPD02 pads, active low
    output wire chrg_n,        // 0: CHRG LED on  (charging)
    output wire stdby_n        // 0: STDBY LED on (done)
);

    localparam [1:0] S_OFF = 2'b00, S_TRICKLE = 2'b01,
                     S_CHARGE = 2'b10, S_DONE = 2'b11;

    // ------------------------------------------------------------------
    // Reset synchronizer: async assert, sync release
    // ------------------------------------------------------------------
    reg [1:0] rsync;
    always @(posedge clk or negedge rst_n)
        if (!rst_n) rsync <= 2'b00;
        else        rsync <= {rsync[0], rst_n};
    wire rst_s_n = rsync[1];

    // ------------------------------------------------------------------
    // Input combining (before sync, so each condition costs one 2-FF pair)
    // ------------------------------------------------------------------
    wire pwr_ok_a  = uvlo_ok_a & vin_gt_bat_a;
    wire temp_ok_a = ~(temp_hot_a | temp_cold_a);

    // 2-FF synchronizer registers (reset value 0 = "not OK" = safe).
    // All flops on the internal reset live in ONE always block (below): SCL's
    // Yosys script runs opt before proc, and Yosys 0.30 then recognises the
    // async reset in only one process if several share the same !rst_s_n.
    reg [1:0] s_pwr, s_ce, s_temp, s_low, s_rech, s_c10;

    wire en       = s_pwr[1] & s_ce[1] & s_temp[1];
    wire bat_low  = s_low[1];
    wire bat_rech = s_rech[1];
    wire i_c10    = s_c10[1];

    // ------------------------------------------------------------------
    // C/10 termination filter: counts only in CHARGE (chg_en & ~sel_trk),
    // never in TRICKLE (trickle current is already C/10).
    // ------------------------------------------------------------------
    reg  [1:0] state;
    reg        done_q;
    reg  [TERM_W-1:0] tcnt;
    wire in_charge = (state == S_CHARGE);
    wire term = in_charge & i_c10 & (tcnt == TERM_CYCLES - 1);

    // next value kept outside the flop block: plain "reset / else load" form,
    // so synthesis maps it to DFCL11 whatever pass order the script uses
    wire [TERM_W-1:0] tcnt_nxt =
        (in_charge & i_c10) ? ((tcnt == TERM_CYCLES - 1) ? tcnt : tcnt + 1'b1)
                            : {TERM_W{1'b0}};


    // ------------------------------------------------------------------
    // Next state
    // ------------------------------------------------------------------
    reg [1:0] nstate;
    always @* begin
        if (!en) nstate = S_OFF;
        else case (state)
            S_OFF:     nstate = bat_low ? S_TRICKLE : S_CHARGE;
            S_TRICKLE: nstate = bat_low ? S_TRICKLE : S_CHARGE;
            S_CHARGE:  nstate = term    ? S_DONE    : S_CHARGE;
            default:   nstate = bat_rech ? S_CHARGE : S_DONE;   // S_DONE
        endcase
    end

    // ------------------------------------------------------------------
    // All flops on rst_s_n: synchronizers, C/10 counter, state and
    // registered (Moore) outputs decoded from nstate
    // ------------------------------------------------------------------
    always @(posedge clk or negedge rst_s_n)
        if (!rst_s_n) begin
            s_pwr  <= 2'b00; s_ce   <= 2'b00; s_temp <= 2'b00;
            s_low  <= 2'b00; s_rech <= 2'b00; s_c10  <= 2'b00;
            tcnt    <= {TERM_W{1'b0}};
            state   <= S_OFF;
            chg_en  <= 1'b0;
            sel_trk <= 1'b0;
            done_q  <= 1'b0;
        end else begin
            s_pwr  <= {s_pwr[0],  pwr_ok_a};
            s_ce   <= {s_ce[0],   ce_a};
            s_temp <= {s_temp[0], temp_ok_a};
            s_low  <= {s_low[0],  bat_low_a};
            s_rech <= {s_rech[0], bat_rech_a};
            s_c10  <= {s_c10[0],  i_lt_c10_a};
            tcnt    <= tcnt_nxt;
            state   <= nstate;
            chg_en  <= (nstate == S_TRICKLE) | (nstate == S_CHARGE);
            sel_trk <= (nstate == S_TRICKLE);
            done_q  <= (nstate == S_DONE);
        end

    assign q2_on   = chg_en;
    assign chrg_n  = ~chg_en;
    assign stdby_n = ~done_q;

endmodule
`default_nettype wire
