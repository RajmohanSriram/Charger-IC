v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -50 30 -0 30 {lab=#net1}
N -50 140 0 140 {lab=#net2}
N -20 -90 -20 30 {lab=#net1}
N -20 -90 90 -90 {lab=#net1}
N 150 -90 280 -90 {lab=#net3}
N 280 -90 280 80 {lab=#net3}
N 260 80 280 80 {lab=#net3}
N 280 80 320 80 {lab=#net3}
N -30 140 -30 260 {lab=#net2}
N -30 320 -30 360 {lab=#net4}
N -240 360 -30 360 {lab=#net4}
N -230 140 -110 140 {lab=#net5}
N -230 30 -110 30 {lab=#net6}
C {charger_schematics/bandgap.sym} -1490 -60 0 0 {name=x1}
C {charger_schematics/bias_gen.sym} -1520 150 0 0 {name=x2}
C {charger_schematics/cmp_p.sym} -900 50 0 0 {name=x4}
C {charger_schematics/cmp_n.sym} -920 -140 0 0 {name=x3}
C {charger_schematics/combiner.sym} -1240 350 0 0 {name=x5}
C {charger_schematics/gate_drv.sym} -1610 -420 0 0 {name=x6}
C {charger_schematics/opamp2.sym} 20 0 0 0 {name=x7}
C {charger_schematics/ota_ea_cc.sym} -1890 40 0 0 {name=x8}
C {charger_schematics/ota_ea_cv.sym} -1890 320 0 0 {name=x9}
C {charger_schematics/q2_drv.sym} -1230 -390 0 0 {name=x10}
C {charger_schematics/tg_mux.sym} -730 -490 0 0 {name=x11}
C {res2_rpp_cp8d.sym} -80 30 3 0 {name=R1a
W=4u
L=1428u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} -80 140 1 0 {name=R1
W=4u
L=1428u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 120 -90 3 0 {name=R2
W=4u
L=1428u
model=RPP
mult=10
spiceprefix=X
}
C {res2_rpp_cp8d.sym} -30 290 0 0 {name=R3
W=4u
L=1428u
model=RPP
mult=1
spiceprefix=X
}
C {charger_schematics/opamp2.sym} 20 520 0 0 {name=x12}
