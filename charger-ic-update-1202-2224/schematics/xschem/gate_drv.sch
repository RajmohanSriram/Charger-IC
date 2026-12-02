v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -30 -0 -0 {lab=mg}
N -0 -30 170 -30 {lab=mg}
N 210 -100 210 -60 {lab=q1g}
N 210 -100 370 -100 {lab=q1g}
N 440 -150 440 -100 {lab=q1g}
N -90 -30 -0 -30 {lab=mg}
N 370 -100 440 -100 {lab=q1g}
N 210 -140 210 -100 {lab=q1g}
N 210 0 210 40 {lab=sd}
N 440 -230 440 -150 {lab=q1g}
N 0 -0 0 20 {lab=mg}
N 0 80 -0 120 {lab=vss}
N 210 100 210 120 {lab=vss}
N 0 50 10 50 {lab=vss}
N 10 50 10 100 {lab=vss}
N 0 100 10 100 {lab=vss}
N 210 -30 300 -30 {lab=vss}
N -200 -30 -150 -30 {lab=comb}
N 210 -310 210 -200 {lab=VDD}
N 440 -310 440 -290 {lab=VDD}
N 440 -260 480 -260 {lab=VDD}
N 480 -300 480 -260 {lab=VDD}
N 440 -300 480 -300 {lab=VDD}
N -60 50 -40 50 {lab=nb}
N 440 -100 510 -100 {lab=q1g}
N 370 -260 400 -260 {lab=offn}
N -200 -360 -180 -360 {lab=VDD}
N -180 -370 -180 -360 {lab=VDD}
N -200 -300 -180 -300 {lab=VSS}
N 30 -360 50 -360 {lab=comb}
N -80 -360 -60 -360 {lab=nb}
N -80 -300 -60 -300 {lab=q1g}
N 40 -300 50 -300 {lab=offn}
N 30 -300 40 -300 {lab=offn}
N -180 -300 -170 -300 {lab=VSS}
N -10 120 0 120 {lab=vss}
N 200 120 210 120 {lab=vss}
N 300 -30 310 -30 {lab=vss}
C {nmos4_n_cp8d.sym} -20 50 0 0 {name=MLB
W=20u
L=4u
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.1e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.1e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.1e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.1e-6)')"
nrd="expr('1.8e-6 / @W ')" nrs="expr('1.8e-6 / @W ')"
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {nmos4_n_cp8d.sym} 190 -30 0 0 {name=Md
W=40u
L=1u
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.1e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.1e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.1e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.1e-6)')"
nrd="expr('1.8e-6 / @W ')" nrs="expr('1.8e-6 / @W ')"
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {pmos4_p_cp8d.sym} 420 -260 0 0 {name=MOFF
W=100u
L=0.8u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.1e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.1e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.1e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.1e-6)')"
nrd="expr('1.8e-6 / @W ')" nrs="expr('1.8e-6 / @W ')"
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {res2_rpp_cp8d.sym} -120 -30 3 0 {name=XRSH
W=2u
L=6000u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 210 -170 0 0 {name=XRPU
W=4u
L=471u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 210 70 0 0 {name=XRD
W=4u
L=235.5u
model=RPP
mult=1
spiceprefix=X
}
C {vdd.sym} 210 -310 0 0 {name=l4 lab=VDD}
C {vdd.sym} 440 -310 0 0 {name=l5 lab=VDD}
C {lab_wire.sym} -200 -30 0 0 {name=p1 sig_type=std_logic lab=comb}
C {lab_wire.sym} 30 -30 0 0 {name=p2 sig_type=std_logic lab=mg
}
C {lab_wire.sym} -60 50 0 0 {name=p3 sig_type=std_logic lab=nb}
C {lab_wire.sym} 210 30 0 1 {name=p4 sig_type=std_logic lab=sd}
C {lab_wire.sym} 510 -100 0 1 {name=p5 sig_type=std_logic lab=q1g}
C {lab_wire.sym} 370 -260 0 0 {name=p6 sig_type=std_logic lab=offn}
C {iopin.sym} -200 -360 0 1 {name=p7 lab=VDD}
C {iopin.sym} -200 -300 0 1 {name=p8 lab=VSS}
C {iopin.sym} -80 -360 0 1 {name=p9 lab=nb}
C {iopin.sym} 30 -360 0 1 {name=p10 lab=comb}
C {iopin.sym} -80 -300 0 1 {name=p11 lab=q1g}
C {vdd.sym} -180 -370 0 0 {name=l6 lab=VDD}
C {lab_wire.sym} 50 -360 0 1 {name=p12 sig_type=std_logic lab=comb}
C {lab_wire.sym} -60 -360 0 1 {name=p13 sig_type=std_logic lab=nb}
C {lab_wire.sym} -60 -300 0 1 {name=p14 sig_type=std_logic lab=q1g}
C {iopin.sym} 30 -300 0 1 {name=p15 lab=offn}
C {lab_wire.sym} 50 -300 0 1 {name=p16 sig_type=std_logic lab=offn}
C {lab_wire.sym} -170 -300 0 1 {name=p17 sig_type=std_logic lab=vss}
C {lab_wire.sym} -10 120 0 0 {name=p18 sig_type=std_logic lab=vss}
C {lab_wire.sym} 200 120 0 0 {name=p19 sig_type=std_logic lab=vss}
C {lab_wire.sym} 310 -30 0 1 {name=p20 sig_type=std_logic lab=vss}
