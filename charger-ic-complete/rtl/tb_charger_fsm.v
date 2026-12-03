// tb_charger_fsm.v -- self-checking testbench for charger_fsm (port list rev. 2 Dec 2026)
// DUT instance is named "uut" (SCL post-layout $sdf_annotate expects it).
// Checks the state via the outputs only (no state_o port any more):
//   OFF     : chg_en=0 sel_trk=0 chrg_n=1 stdby_n=1
//   TRICKLE : chg_en=1 sel_trk=1 chrg_n=0 stdby_n=1
//   CHARGE  : chg_en=1 sel_trk=0 chrg_n=0 stdby_n=1
//   DONE    : chg_en=0 sel_trk=0 chrg_n=1 stdby_n=0
`timescale 1us/1ns
`default_nettype none

module tb_charger_fsm;
    reg clk = 0, rst_n = 0;
    reg ce = 0, uvlo_ok = 0, vin_gt_bat = 0, temp_hot = 0, temp_cold = 0;
    reg bat_low = 0, bat_rech = 0, i_lt_c10 = 0;
    wire chg_en, sel_trk, q2_on, chrg_n, stdby_n;

    charger_fsm uut (
        .clk(clk), .rst_n(rst_n),
        .ce_a(ce), .uvlo_ok_a(uvlo_ok), .vin_gt_bat_a(vin_gt_bat),
        .temp_hot_a(temp_hot), .temp_cold_a(temp_cold),
        .bat_low_a(bat_low), .bat_rech_a(bat_rech), .i_lt_c10_a(i_lt_c10),
        .chg_en(chg_en), .sel_trk(sel_trk), .q2_on(q2_on),
        .chrg_n(chrg_n), .stdby_n(stdby_n));

    always #122 clk = ~clk;   // ~4.1 kHz

    localparam OFF = 0, TRICKLE = 1, CHARGE = 2, DONE = 3;
    integer errors = 0, checks = 0;

    task tick(input integer n); integer k; begin
        for (k = 0; k < n; k = k + 1) @(posedge clk);
        #1;
    end endtask

    function [8*8-1:0] sname(input integer s);
        case (s) OFF: sname = "OFF"; TRICKLE: sname = "TRICKLE";
                 CHARGE: sname = "CHARGE"; default: sname = "DONE"; endcase
    endfunction

    task expect_state(input integer s, input [8*44-1:0] msg);
        reg e_en, e_trk, e_chrg_n, e_stdby_n;
    begin
        checks = checks + 1;
        e_en      = (s == TRICKLE || s == CHARGE);
        e_trk     = (s == TRICKLE);
        e_chrg_n  = !e_en;
        e_stdby_n = (s != DONE);
        if (chg_en !== e_en || sel_trk !== e_trk || q2_on !== e_en ||
            chrg_n !== e_chrg_n || stdby_n !== e_stdby_n) begin
            errors = errors + 1;
            $display("FAIL @%0.1f ms: %0s : expected %0s, got chg_en=%b sel_trk=%b q2_on=%b chrg_n=%b stdby_n=%b",
                     $realtime/1000.0, msg, sname(s), chg_en, sel_trk, q2_on, chrg_n, stdby_n);
        end else
            $display("pass @%0.1f ms: %0s -> %0s", $realtime/1000.0, msg, sname(s));
    end endtask

    // Outputs may only change right after a rising clock edge
    always @(chg_en or sel_trk or stdby_n or chrg_n or q2_on)
        if ($time > 0 && clk !== 1'b1 && rst_n) begin
            errors = errors + 1;
            $display("FAIL: output changed away from clock edge at %0t", $time);
        end

    task power_good; begin uvlo_ok = 1; vin_gt_bat = 1; ce = 1; temp_hot = 0; temp_cold = 0; end endtask

    initial begin
        $dumpfile("tb_charger_fsm.vcd");
        $dumpvars(0, tb_charger_fsm);

        tick(2);  expect_state(OFF, "in reset, LEDs off");
        rst_n = 1; tick(4); expect_state(OFF, "after reset, nothing ok");

        // 1. Plug in with a deeply discharged cell
        power_good; bat_low = 1; bat_rech = 1;
        tick(2); expect_state(OFF, "2-FF sync latency");
        tick(1); expect_state(TRICKLE, "power good, BAT<2.9V");

        // 2. C/10 ignored in TRICKLE
        i_lt_c10 = 1; tick(20); expect_state(TRICKLE, "I<C/10 ignored in TRICKLE");
        i_lt_c10 = 0;

        // 3. BAT rises above 2.9 V
        bat_low = 0; tick(3); expect_state(CHARGE, "BAT>2.9V -> CHARGE");

        // 4. Short C/10 dip (5 clocks) must not terminate
        i_lt_c10 = 1; tick(5); i_lt_c10 = 0; tick(4); expect_state(CHARGE, "5-clock C/10 dip ignored");

        // 5. Long charge with no termination stays in CHARGE
        tick(200); expect_state(CHARGE, "long CHARGE stays CHARGE");

        // 6. Cell reaches CV (BAT > 4.05 V), then sustained C/10 -> DONE
        bat_rech = 0; i_lt_c10 = 1; tick(8); expect_state(CHARGE, "C/10 filter still counting");
        tick(4); expect_state(DONE, "sustained C/10 -> DONE");
        tick(20); expect_state(DONE, "DONE holds (BAT>4.05V)");

        // 7. Recharge
        bat_rech = 1; i_lt_c10 = 0; tick(3); expect_state(CHARGE, "BAT<4.05V -> recharge");

        // 8. Temperature faults (each input on its own)
        temp_hot = 1; tick(3); expect_state(OFF, "temp_hot -> OFF");
        tick(10); expect_state(OFF, "stays OFF while hot");
        temp_hot = 0; tick(3); expect_state(CHARGE, "temp back in window -> CHARGE");
        temp_cold = 1; tick(3); expect_state(OFF, "temp_cold -> OFF");
        temp_cold = 0; tick(3); expect_state(CHARGE, "cold cleared -> CHARGE");

        // 9. Supply conditions
        vin_gt_bat = 0; tick(3); expect_state(OFF, "VBUS < BAT+100mV -> OFF");
        vin_gt_bat = 1; tick(3); expect_state(CHARGE, "VBUS > BAT again -> CHARGE");
        uvlo_ok = 0; tick(3); expect_state(OFF, "UVLO -> OFF");
        uvlo_ok = 1; bat_low = 1; tick(3); expect_state(TRICKLE, "UVLO ok, low cell -> TRICKLE");
        bat_low = 0; tick(3);

        // 10. CE
        ce = 0; tick(3); expect_state(OFF, "CE low -> OFF");
        ce = 1; tick(3); expect_state(CHARGE, "CE high -> CHARGE");

        // 11. Fault in DONE, then recovery returns to CHARGE (bat_rech decides later)
        bat_rech = 0; i_lt_c10 = 1; tick(12); expect_state(DONE, "second termination -> DONE");
        temp_hot = 1; tick(3); expect_state(OFF, "temp fault in DONE -> OFF");
        temp_hot = 0; i_lt_c10 = 0; tick(3); expect_state(CHARGE, "restart after fault -> CHARGE");

        // 12. Async reset mid-charge
        #50 rst_n = 0; #1; expect_state(OFF, "async reset asserts immediately");
        #100 rst_n = 1; tick(2); expect_state(OFF, "reset release is synchronous");
        tick(4); expect_state(CHARGE, "restarts after reset");

        $display("------------------------------------------------");
        if (errors == 0) $display("ALL %0d CHECKS PASSED", checks);
        else             $display("ERRORS: %0d (of %0d checks)", errors, checks);
        $finish;
    end
    initial $sdf_annotate("/home/echiphub/OpenLane/designs/project_scl_cp8d/charger_fsm/runs/RUN/results/sta/charger_fsm_rt.sdf", uut);
endmodule
`default_nettype wire
