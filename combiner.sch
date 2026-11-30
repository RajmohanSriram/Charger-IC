v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 350 170 350 190 {lab=comb}
N 350 170 730 170 {lab=comb}
N 730 170 730 190 {lab=comb}
N 540 170 540 190 {lab=comb}
N 730 170 890 170 {lab=comb}
N 890 120 890 170 {lab=comb}
N 890 170 990 170 {lab=comb}
N 350 190 380 190 {lab=comb}
N 380 190 380 220 {lab=comb}
N 350 220 380 220 {lab=comb}
N 540 190 570 190 {lab=comb}
N 570 190 570 220 {lab=comb}
N 540 220 570 220 {lab=comb}
N 730 190 760 190 {lab=comb}
N 760 190 760 220 {lab=comb}
N 730 220 760 220 {lab=comb}
N 890 10 890 60 {lab=VDD}
N 790 90 850 90 {lab=pb}
N -150 60 -150 160 {lab=enb}
N -210 30 -190 30 {lab=#net1}
N -210 30 -210 190 {lab=#net1}
N -210 190 -190 190 {lab=#net1}
N 40 10 40 160 {lab=ss}
N 40 0 40 10 {lab=ss}
N -150 110 -60 110 {lab=enb}
N -60 110 -60 190 {lab=enb}
N -60 190 0 190 {lab=enb}
N 40 70 180 70 {lab=ss}
N 180 70 180 110 {lab=ss}
N 150 150 150 240 {lab=0}
N 150 240 210 240 {lab=0}
N 210 150 210 240 {lab=0}
N 180 150 180 240 {lab=0}
N -150 220 -150 270 {lab=0}
N 40 220 40 270 {lab=0}
N 180 240 180 270 {lab=0}
N 350 250 350 270 {lab=0}
N 540 250 540 270 {lab=0}
N 730 250 730 270 {lab=0}
N -150 190 -140 190 {lab=0}
N -140 190 -140 240 {lab=0}
N -150 240 -140 240 {lab=0}
N 40 190 50 190 {lab=0}
N 50 190 50 250 {lab=0}
N 40 250 50 250 {lab=0}
N -150 -40 -150 -0 {lab=VDD}
N 40 -90 40 -60 {lab=VDD}
N -150 -90 -150 -40 {lab=VDD}
N -150 30 -140 30 {lab=VDD}
N -140 -30 -140 30 {lab=VDD}
N -150 -30 -140 -30 {lab=VDD}
N 40 -30 50 -30 {lab=VDD}
N 50 -70 50 -30 {lab=VDD}
N 40 -70 50 -70 {lab=VDD}
N -40 -30 -0 -30 {lab=pb}
N 670 220 690 220 {lab=ss}
N 480 220 500 220 {lab=y2}
N 290 220 310 220 {lab=y1}
N 230 -100 250 -100 {lab=VDD}
N 250 -110 250 -100 {lab=VDD}
N 340 -100 360 -100 {lab=VSS}
N 360 -100 360 -90 {lab=VSS}
N 440 -100 460 -100 {lab=y1}
N 540 -100 560 -100 {lab=y2}
N 670 -100 690 -100 {lab=comb}
C {pmos4_p_cp8d.sym} 330 220 0 0 {name=Mf1
W=20u
L=10u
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
C {pmos4_p_cp8d.sym} 520 220 0 0 {name=Mf2
W=20u
L=10u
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
C {pmos4_p_cp8d.sym} 710 220 0 0 {name=Mf3
W=20u
L=10u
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
C {pmos4_p_cp8d.sym} 870 90 0 0 {name=MPM
W=120u
L=4u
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
C {vdd.sym} 890 10 0 0 {name=l1 lab=VDD}
C {pmos4_p_cp8d.sym} 20 -30 0 0 {name=MSS
W=10u
L=100u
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
C {pmos4_p_cp8d.sym} -170 30 0 0 {name=MIP
W=4u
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
C {nmos4_n_cp8d.sym} -170 190 0 0 {name=MIN
W=2u
L=0.8u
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
C {nmos4_n_cp8d.sym} 20 190 0 0 {name=MR
W=4u
L=0.8u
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
C {nmos4_n_cp8d.sym} 180 130 1 0 {name=MCS
W=160u
L=160u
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
C {gnd.sym} -150 270 0 0 {name=l2 lab=0}
C {gnd.sym} 40 270 0 0 {name=l3 lab=0}
C {gnd.sym} 180 270 0 0 {name=l4 lab=0}
C {gnd.sym} 350 270 0 0 {name=l5 lab=0}
C {gnd.sym} 540 270 0 0 {name=l6 lab=0}
C {gnd.sym} 730 270 0 0 {name=l7 lab=0}
C {vdd.sym} -150 -90 0 0 {name=l8 lab=VDD}
C {vdd.sym} 40 -90 0 0 {name=l9 lab=VDD}
C {lab_wire.sym} -40 -30 0 0 {name=p1 sig_type=std_logic lab=pb}
C {lab_wire.sym} 40 70 0 1 {name=p2 sig_type=std_logic lab=ss}
C {lab_wire.sym} -150 110 0 1 {name=p3 sig_type=std_logic lab=enb}
C {lab_wire.sym} 670 220 0 0 {name=p4 sig_type=std_logic lab=ss}
C {lab_wire.sym} 790 90 0 0 {name=p5 sig_type=std_logic lab=pb}
C {lab_wire.sym} 990 170 0 1 {name=p6 sig_type=std_logic lab=comb}
C {lab_wire.sym} 480 220 0 0 {name=p7 sig_type=std_logic lab=y2}
C {lab_wire.sym} 290 220 0 0 {name=p8 sig_type=std_logic lab=y1}
C {iopin.sym} 230 -100 0 1 {name=p9 lab=VDD}
C {iopin.sym} 340 -100 0 1 {name=p10 lab=VSS}
C {iopin.sym} 440 -100 0 1 {name=p11 lab=y1}
C {iopin.sym} 540 -100 0 1 {name=p12 lab=y2}
C {iopin.sym} 670 -100 0 1 {name=p13 lab=comb}
C {vdd.sym} 250 -110 0 0 {name=l10 lab=VDD}
C {gnd.sym} 360 -90 0 0 {name=l11 lab=0}
C {lab_wire.sym} 460 -100 0 1 {name=p14 sig_type=std_logic lab=y1}
C {lab_wire.sym} 560 -100 0 1 {name=p15 sig_type=std_logic lab=y2}
C {lab_wire.sym} 690 -100 0 1 {name=p16 sig_type=std_logic lab=comb}
