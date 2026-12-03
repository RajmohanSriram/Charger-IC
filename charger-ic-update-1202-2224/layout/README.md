# Layout — 18650 charger IC (SCL 0.8 µm CP8D, 3 × 3 mm)

Full-chip layout of the charger: SCL 3 × 3 mm pad frame, the analog front end (`charger_afe`) and the
OpenLane-hardened FSM (`charger_fsm`). Two metal layers (metal1 / metal2), single poly.

| | |
|---|---|
| Top cell | `chip_top` (single top cell, 3000 × 3000 µm) |
| Core | 2390 × 2390 µm inside the pad ring |
| DRC | **Clean** — SCL `cp8d_drc.drc` (full chip, including FSM and pads) |
| LVS | **Match, 37/37 circuits** — SCL stock deck `lvs_os_scl_cp8d.lvs` against `netlist/chip_top.cdl` (no black boxes) |
| Tools | KLayout 0.30.5 (eChipHub VM); also checked with 0.28.16 |

![floorplan](images/floorplan_labeled.png)

## Files

| Path | What |
|---|---|
| `chip_top_final.gds` | Tape-out GDS (top cell `chip_top`) |
| `netlist/chip_top.cdl` | Full-chip reference netlist for LVS: xschem analog schematics + SCL pad netlists + FSM gate-level netlist (from `charger_fsm_rt_pwr.v`) + SCL standard cells |
| `blocks/charger_blocks_routed.gds` | Every analog block as its own routed cell, ports brought out as labelled metal1 pins along the top edge |
| `blocks/charger_fsm.gds` | FSM as delivered by OpenLane (841.8 × 828.2 µm) |
| `reports/chip_top_drc.lyrdb` | Full-chip DRC report (empty = clean) — open in Tools → Marker Browser |
| `reports/chip_top.lvsdb` | Full-chip LVS database — open in Tools → Netlist Browser |
| `reports/chip_top_extracted.cir` | Netlist extracted from the layout |
| `images/` | Floorplan, full-chip and block screenshots |

## Re-running sign-off (eChipHub VM)

```bash
# DRC
klayout -b -rd input=$PWD/chip_top_final.gds -rd report1=$PWD/chip_top_drc.lyrdb \
  -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/cp8d_drc.drc
# LVS
klayout -b -rd input=$PWD/chip_top_final.gds -rd top_cell=chip_top \
  -rd schematic1=$PWD/netlist/chip_top.cdl -rd report=$PWD/chip_top.lvsdb \
  -rd target_netlist1=$PWD/chip_top_extracted.cir \
  -r $PDK_ROOT/$PDK/libs.tech/klayout/tech/lvs/lvs_os_scl_cp8d.lvs
```
Expected: an empty DRC report, and `Congratulations! Netlists match.` The two warnings
`OS_SCL_logo$1: Gate shape touches no diffusion` come from SCL's logo in the frame and are harmless.

## Block verification (each block on its own)

| Block | DRC | LVS vs xschem |
|---|---|---|
| tg_mux, cmp_n, cmp_p, q2_drv, gate_drv, opamp2, bias_gen, bandgap, combiner, ota_ea_cv, ota_ea_cc, ntc_win | clean | match |

## Floorplan

- **AFE** (17 block instances + loose resistors) fills the bottom and left of the core, cell origin at (310, 440) µm.
  Row order bottom→top: loose resistors / NTC window / bandgap / sense amp → CC error amp / reference buffers / bias →
  gate driver / CV error amp / comparators → min combiner.
- **FSM** sits in the top-right corner at (1830, 1784) µm, next to its digital pads.
- Rows separated by 40 µm routing channels; ~15 µm channels between the AFE and the pad ring on each side.

## Pads (28 frame positions; 19 used)

| Side | Pads (left→right / bottom→top) |
|---|---|
| Bottom | cs_p (SPAD00), q1_g (ASPAD00), ycc (ASPAD00), cs_n (SPAD00), temp (SPAD00), fb (SPAD00), vref (ASPAD00) |
| Right | q2_g (ASPAD00), PVSS01, PVDD01, CHRG_N (OTPD02), STBY_N (OTPD02) |
| Top | CHG_EN test (OTPD02), CMP_C10 test (OTPD02), CE (IPPD00), CLK (IPPD00), RST_N (IPPD00) |
| Left | PVDD01, PVSS01 |
| Unused | 4 × ASPAD00 + 5 × SPAD00 kept from SCL's default frame, unconnected (left ×5, right ×2, top ×2) |

All four power pads are tied together by the frame rings; the core is wired to the left PVDD and right PVSS.
Bond all four power pads.

## How the layout was made

Generated with KLayout's Python API (`klayout.db`); scripts are in `tools/layout_gen/`.

1. **Devices** (`cp8d_mos.py`): parametric MOSFETs (fingered, with S/D straps, gate contact and bulk tap),
   serpentine RPP / RNW resistors (straight strips joined in metal1, so each extracts exactly), and the
   1:8 common-centroid p+/n-well diode array for the bandgap. All DRC-checked against `cp8d_drc.drc`.
2. **Blocks** (`build_blocks.py`, `autoroute.py`): devices taken from the xschem netlist, placed in rows
   (PMOS on a shared VDD well, isolated-bulk PMOS in their own wells, NMOS, passives), then routed by a
   two-layer grid maze router with DRC spacing built in. Ports come out on a pin row with nothing routed above it.
3. **Chip** (`build_chip.py`, `place_afe.py`, `route_full.py`, `autoroute_top.py`): SCL frame with pad cells
   swapped per slot, pad terminals found from their labels, metal2→via→metal1 connectors, AFE blocks and FSM
   placed, then all inter-block and pad nets routed in one pass with rip-up-and-retry.
4. **Netlists** (`xs2cdl.py`, `build_full_cdl.py`): xschem netlist → KLayout-readable CDL; full-chip CDL assembly.

Note: the scripts were written for the build machine and use absolute paths; they are kept as a record of how
the layout was generated, not as a turnkey flow.

## Known limitations

- **Power routing is 2 µm wide** (VDD/VSS inside the AFE and to the pads). IR drop could shift the 4.2 V
  regulation point by tens of mV at mA-level supply current.
- **Bandgap diodes**: 1 unit vs 8 units of 10 × 10 µm p+/n-well. Ratio exact; absolute area may differ from what
  the schematic's `area=` meant — worth a re-sim.
- **Matching**: differential pairs and mirrors are side by side, not interdigitated/common-centroid.

## Licensing

`chip_top_final.gds`, `blocks/charger_fsm.gds` and `netlist/chip_top.cdl` contain SCL pad cells, standard cells
and pad/standard-cell netlists. Keep the repository private (shuttle terms).
