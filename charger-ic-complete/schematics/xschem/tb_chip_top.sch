v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {charger_schematics/chip_top.sym} 0 0 0 0 {name=XCHIP}
C {lab_pin.sym} 130 0 0 0 {name=lp1 sig_type=std_logic lab=VDD}
C {gnd.sym} 130 380 0 0 {name=lg2 lab=0}
C {gnd.sym} 280 30 0 0 {name=lg3 lab=0}
C {lab_pin.sym} 280 50 0 0 {name=lp4 sig_type=std_logic lab=csp}
C {lab_pin.sym} 280 70 0 0 {name=lp5 sig_type=std_logic lab=p_ce}
C {lab_pin.sym} 280 90 0 0 {name=lp6 sig_type=std_logic lab=p_rstn}
C {lab_pin.sym} 280 110 0 0 {name=lp7 sig_type=std_logic lab=p_clk}
C {lab_pin.sym} 280 130 0 0 {name=lp8 sig_type=std_logic lab=fb}
C {lab_pin.sym} 280 150 0 0 {name=lp9 sig_type=std_logic lab=temp}
C {lab_pin.sym} 280 170 0 0 {name=lp10 sig_type=std_logic lab=p_chrgn}
C {lab_pin.sym} 280 190 0 0 {name=lp11 sig_type=std_logic lab=p_stdbyn}
C {lab_pin.sym} 280 210 0 0 {name=lp12 sig_type=std_logic lab=tp_chgen}
C {lab_pin.sym} 280 230 0 0 {name=lp13 sig_type=std_logic lab=tp_c10}
C {lab_pin.sym} 280 270 0 0 {name=lp14 sig_type=std_logic lab=q2_g}
C {lab_pin.sym} 280 290 0 0 {name=lp15 sig_type=std_logic lab=q1_g}
C {lab_pin.sym} 280 310 0 0 {name=lp16 sig_type=std_logic lab=vref}
C {lab_pin.sym} 280 330 0 0 {name=lp17 sig_type=std_logic lab=ycc}
T {chip_top: P_CSN goes to the ground end of Rs (Kelvin); vref, ycc, tp_* are probe-only nets} -20 -80 0 0 0.35 0.35 {}
C {charger_schematics/dmp3056ldm.sym} -900 0 0 0 {name=XQ1}
C {lab_pin.sym} -880 -30 0 0 {name=lp18 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -920 0 0 0 {name=lp19 sig_type=std_logic lab=q1_g}
C {lab_pin.sym} -880 30 0 0 {name=lp20 sig_type=std_logic lab=mid}
C {pmos4.sym} -900 150 0 0 {name=MQ2 model=pext w=1 l=1 del=0 m=1}
C {lab_pin.sym} -880 120 0 0 {name=lp21 sig_type=std_logic lab=bp}
C {lab_pin.sym} -920 150 0 0 {name=lp22 sig_type=std_logic lab=q2_g}
C {lab_pin.sym} -880 180 0 0 {name=lp23 sig_type=std_logic lab=mid}
C {lab_pin.sym} -880 150 0 0 {name=lp24 sig_type=std_logic lab=bp}
C {capa.sym} -1020 150 0 0 {name=CQ2g value=900p m=1}
C {lab_pin.sym} -1020 120 0 0 {name=lp25 sig_type=std_logic lab=q2_g}
C {lab_pin.sym} -1020 180 0 0 {name=lp26 sig_type=std_logic lab=bp}
T {Q1 = DMP3056LDM (real model). Q2 = level-1 PMOS stand-in (Vth -1.9 V, ~40 mohm at Vgs -5 V) + 900p Cgs; swap to DMP for a final check} -1020 -90 0 0 0.35 0.35 {}
C {res.sym} -760 150 0 0 {name=Rq2 value=100k m=1}
C {lab_pin.sym} -760 120 0 0 {name=lp27 sig_type=std_logic lab=q2_g}
C {lab_pin.sym} -760 180 0 0 {name=lp28 sig_type=std_logic lab=bp}
C {capa.sym} -660 150 0 0 {name=Cout value=10u m=1}
C {lab_pin.sym} -660 120 0 0 {name=lp29 sig_type=std_logic lab=bp}
C {gnd.sym} -660 180 0 0 {name=lg30 lab=0}
C {res.sym} -560 100 0 0 {name=Rt value=68k m=1}
C {lab_pin.sym} -560 70 0 0 {name=lp31 sig_type=std_logic lab=bp}
C {lab_pin.sym} -560 130 0 0 {name=lp32 sig_type=std_logic lab=fb}
C {res.sym} -560 200 0 0 {name=Rb value=100k m=1}
C {lab_pin.sym} -560 170 0 0 {name=lp33 sig_type=std_logic lab=fb}
C {gnd.sym} -560 230 0 0 {name=lg34 lab=0}
C {vsource.sym} -420 60 0 0 {name=Vocv value="pwl(0 2.6 9.5m 2.6 10m 3.7 16m 3.7 24m 4.2 34m 4.2 35m 3.95 42m 3.95)" savecurrent=false}
C {lab_pin.sym} -420 30 0 0 {name=lp35 sig_type=std_logic lab=bp}
C {lab_pin.sym} -420 90 0 0 {name=lp36 sig_type=std_logic lab=n}
C {vsource.sym} -420 160 0 0 {name=Vibat value=0 savecurrent=false}
C {lab_pin.sym} -420 130 0 0 {name=lp37 sig_type=std_logic lab=n}
C {lab_pin.sym} -420 190 0 0 {name=lp38 sig_type=std_logic lab=nm}
C {res.sym} -420 260 0 0 {name=Rint value=0.15 m=1}
C {lab_pin.sym} -420 230 0 0 {name=lp39 sig_type=std_logic lab=nm}
C {lab_pin.sym} -420 290 0 0 {name=lp40 sig_type=std_logic lab=csp}
C {res.sym} -420 360 0 0 {name=Rs value=0.2 m=1}
C {lab_pin.sym} -420 330 0 0 {name=lp41 sig_type=std_logic lab=csp}
C {gnd.sym} -420 390 0 0 {name=lg42 lab=0}
T {cell = OCV profile + Rint:  2.6 V trickle | 3.7 V CC | ramp to 4.2 V (CV taper, C/10, DONE) | 3.95 V recharge} -390 0 0 0 0.35 0.35 {}
C {res.sym} -900 380 0 0 {name=Rntc value=10k m=1}
C {lab_pin.sym} -900 350 0 0 {name=lp43 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -900 410 0 0 {name=lp44 sig_type=std_logic lab=temp}
C {res.sym} -900 480 0 0 {name=Rtb value=6.04k m=1}
C {lab_pin.sym} -900 450 0 0 {name=lp45 sig_type=std_logic lab=temp}
C {gnd.sym} -900 510 0 0 {name=lg46 lab=0}
C {capa.sym} -800 480 0 0 {name=Ctemp value=100n m=1}
C {lab_pin.sym} -800 450 0 0 {name=lp47 sig_type=std_logic lab=temp}
C {gnd.sym} -800 510 0 0 {name=lg48 lab=0}
T {NTC network: Rntc = 10k at 25 C (3k = hot, 30k = cold)} -960 320 0 0 0.35 0.35 {}
C {vsource.sym} 600 0 0 0 {name=VDD value="pwl(0 0 200u \{vdd\})" savecurrent=false}
C {lab_pin.sym} 600 -30 0 0 {name=lp49 sig_type=std_logic lab=VDD}
C {gnd.sym} 600 30 0 0 {name=lg50 lab=0}
C {vsource.sym} 740 0 0 0 {name=Vclk value="pulse(0 \{vdd\} 0 50n 50n \{tclk/2-50n\} \{tclk\})" savecurrent=false}
C {lab_pin.sym} 740 -30 0 0 {name=lp51 sig_type=std_logic lab=p_clk}
C {gnd.sym} 740 30 0 0 {name=lg52 lab=0}
C {vsource.sym} 880 0 0 0 {name=Vrst value="pwl(0 0 \{trst\} 0 \{trst+1u\} \{vdd\})" savecurrent=false}
C {lab_pin.sym} 880 -30 0 0 {name=lp53 sig_type=std_logic lab=p_rstn}
C {gnd.sym} 880 30 0 0 {name=lg54 lab=0}
C {res.sym} 600 180 0 0 {name=Rce value=10k m=1}
C {lab_pin.sym} 600 150 0 0 {name=lp55 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 600 210 0 0 {name=lp56 sig_type=std_logic lab=p_ce}
C {res.sym} 740 180 0 0 {name=Rchrg value=1k m=1}
C {lab_pin.sym} 740 150 0 0 {name=lp57 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 740 210 0 0 {name=lp58 sig_type=std_logic lab=p_chrgn}
C {res.sym} 880 180 0 0 {name=Rstdby value=1k m=1}
C {lab_pin.sym} 880 150 0 0 {name=lp59 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 880 210 0 0 {name=lp60 sig_type=std_logic lab=p_stdbyn}
T {VBUS ramp, 1 kHz clock (board 74HC14 RC osc), reset release, CE pull-up, LED stand-ins} 580 -80 0 0 0.35 0.35 {}
C {code_shown.sym} -900 720 0 0 {name=MODELS only_toplevel=false value="* CP8D typical (NOM) corner + external FET model
.include /opt/pdks/SCL_0.8_µm_PDK/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.tech/ngpsice/model/hspice/models49/mos/tntp49_5v
.include /opt/pdks/SCL_0.8_µm_PDK/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.tech/ngpsice/model/hspice/models49/diode/diodes.par
.include /opt/pdks/SCL_0.8_µm_PDK/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.tech/ngpsice/model/hspice/models49/res/typ/ndiffr
.include /opt/pdks/SCL_0.8_µm_PDK/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.tech/ngpsice/model/hspice/models49/res/typ/npr
.include /opt/pdks/SCL_0.8_µm_PDK/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.tech/ngpsice/model/hspice/models49/res/typ/nwr
.include /opt/pdks/SCL_0.8_µm_PDK/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.tech/ngpsice/model/hspice/models49/res/typ/pdiffr
.include /opt/pdks/SCL_0.8_µm_PDK/SCL_CP8D_PDK_v1/analog_cp8d/Open_Source_SCL_0.8micron_PDK/open_source_scl_cp8d/open_pdks/scl_cp8d/libs.tech/ngpsice/model/hspice/models49/res/typ/ppr
.include /home/echiphub/charger_schematics/DMP3056LDM.spice"}
C {code_shown.sym} 600 360 0 0 {name=SIM only_toplevel=false value=".param vdd=5 tclk=1m trst=400u
.model pext pmos level=1 vto=-1.9 kp=9.6
.options method=gear reltol=1e-3

.control
  save v(bp) v(fb) v(csp) v(q1_g) v(q2_g) v(mid) v(p_chrgn) v(p_stdbyn) i(vibat) v(p_rstn) v(p_clk)
  save v(xchip.chg_en) v(xchip.cmp_c10) v(xchip.sel_trk)
  tran 1u 42m
  write tb_chip_top.raw
  meas tran t_en     when v(xchip.chg_en)=2.5 rise=1
  meas tran i_trk    avg i(vibat) from=8.6m to=9.4m
  meas tran t_cc     when v(xchip.sel_trk)=2.5 fall=1
  meas tran i_cc     avg i(vibat) from=14m to=16m
  meas tran t_cv     when v(bp)=4.15 rise=1
  meas tran vfloat   avg v(bp) from=23m to=24m
  meas tran t_c10    when i(vibat)=0.05 fall=1 from=16m
  meas tran t_done   when v(p_stdbyn)=2.5 fall=1
  meas tran t_off    when v(xchip.chg_en)=2.5 fall=1
  meas tran t_rech   when v(xchip.chg_en)=2.5 rise=2
  meas tran i_rech   avg i(vibat) from=40m to=42m
  meas tran stdby_end find v(p_stdbyn) at=41.9m
  plot v(bp) v(xchip.chg_en) v(xchip.sel_trk) v(p_stdbyn)
  plot i(vibat)
.endc"}
T {sel_trk: label the SEL_TRK wire in chip_top.sch "SEL_TRK" (else drop it from the save list)} 600 320 0 0 0.35 0.35 {}
