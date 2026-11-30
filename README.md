# 18650 single-cell Li-ion charger IC — SCL 0.8 µm CP8D

A TP4056-class linear charger (trickle → CC 500 mA → CV 4.2 V → DONE, with auto-recharge and UVLO). It is designed on the SCL CP8D 5 V process for the eChipHub shuttle.
Die: standard 3 mm × 3 mm pad frame, core about 2390 µm × 2390 µm, 28 pads (24 I/O + 2 VDD + 2 VSS).

> **Keep this project private.** `pdk/cp8d/` contains SCL process model files, which fall under the foundry/shuttle terms.

## Layout

| Path | Contents |
|---|---|
| `sim/charger_analog.lib` | All analog blocks as sized transistor-level ngspice `.subckt`s. Top analog wrapper: `charger_afe` |
| `sim/ext.lib` | PCB parts: Q1/Q2 external PMOS (placeholder model), Kelvin Rsense, battery model |
| `sim/charger_top.cir` | Full-chip testbench with a behavioral state machine (stand-in for the digital RTL) |
| `sim/tests/` | Per-block characterisation and corner sweeps (bias, sense amp, reference, loops, comparators, full-chip corners) |
| `sim/behavioral/` | Early behavioral models (`charger_beh.lib`) for system-level and digital co-simulation |
| `pdk/cp8d/` | `cp8d.lib` corner wrapper (`NOM SLOW FAST SLOWFAST FASTSLOW`) and cleaned ngspice-compatible models |
| `docs/block_diagram/` | System block diagram (SVG/PNG) |
| `docs/schematics/` | KiCad-style reference schematics of every block (PDF, plus a PNG/SVG for each sheet) |
| `tools/schematic_gen/` | Python scripts that generate those schematic drawings |

## Running

Requires ngspice (≥ 38) and Python 3. All commands are run from `sim/`:

```bash
cd sim
ngspice -b charger_top.cir             # full charge cycle, 45 ms, NOM corner
python3 tests/bias.py                  # bias generator across corners / P vs PA
python3 tests/top_corners.py           # 40-case full-chip corner sweep (slow)
```

Corner selection: `.lib ../pdk/cp8d/cp8d.lib <CORNER>`. For the analog PMOS fit, replace ` P W=` with ` PA W=` in the library (the test scripts do this automatically).

## Block list (`charger_analog.lib`)

`bias_gen`, `opamp2`, `sense_amp`, `bandgap_v2`, `refgen`, `tg_mux`, `ota_ea` (one each for CC and CV), `combiner`, `gate_drv`, `q2_drv`, `cmp_n`, `cmp_p`, `uvlo`, `vinbat`, `charger_afe`.

## Interface to the digital block (`charger_afe` pins)

| Pin | Dir (analog side) | Meaning |
|---|---|---|
| `en` | in | Enable the charge loop (soft-start) |
| `sel_trk` | in | 1 = trickle target (vtr = 1.6 V), 0 = CC target (v2p5) |
| `q2on` | in | Turn on the reverse-blocking PMOS Q2 |
| `offn` | in | 0 = force Q1 off |
| `cmp_trk` | out | BAT below 2.9 V (FB < 1.726 V) |
| `cmp_rech` | out | BAT below 4.05 V (FB < 2.411 V) → recharge |
| `cmp_c10` | out | Charge current below C/10 |
| `uvlo_ok` | out | VIN above the UVLO threshold |
| `vin_gt_bat` | out | VIN sufficiently above BAT |

State-machine rules the RTL must follow:
1. Latch trickle→CC.
2. Blank `cmp_c10` after enable and after the trickle→CC step.
3. Allow DONE only from CC/CV.
4. Deglitch `uvlo_ok`/power-ok.

## Status (40 corners: 5 process × P/PA × 0/85 °C × VIN 4.5/5.5 V)

| Item | Result |
|---|---|
| Trickle current | 46.6–49.8 mA |
| CC current | 494.8–502.0 mA |
| Float voltage | 4.18–4.236 V (spread comes from bandgap tempco) |
| DONE, recharge, UVLO | Correct in all cases |

## Open items

- [ ] Float-voltage drift over temperature: trim or curvature correction
- [ ] Real DMP3056
- [ ] No mismatch models; resistor models are typical only
- [ ] `opamp2` Cc/Rz still ideal. Planned: Rz = RPP W 4 µm / L 1428 µm; Cc = PMOS accumulation cap 42 × 42 µm
- [ ] `sense_amp` resistors still ideal. Planned: RPP unit 10 kΩ = W 4 µm / L 1428 µm; R1 = 1 unit, R2 = 10 units in series, common-centroid with end dummies
- [ ] Bandgap resistors and UVLO RNW could move to RPP
- [ ] Widen `Msp`/`Ms3` in `bias_gen` to 4 µm
- [ ] ESD diode to VDD on the Q2G pad
- [ ] VIN-removal reverse-current test; 1 MΩ vs 100 kΩ Q2 pull-up
- [ ] xschem schematics + symbols drawn from the final netlist
- [ ] Layout
