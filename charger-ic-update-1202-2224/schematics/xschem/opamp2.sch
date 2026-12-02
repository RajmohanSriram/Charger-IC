v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 140 190 140 {lab=a}
N 0 20 -0 110 {lab=a}
N 230 20 230 110 {lab=b}
N 0 90 60 90 {lab=a}
N 60 100 60 140 {lab=a}
N 60 90 60 100 {lab=a}
N 0 -100 0 -40 {lab=t}
N 0 -100 230 -100 {lab=t}
N 230 -100 230 -40 {lab=t}
N 120 -180 120 -100 {lab=t}
N 590 -130 590 110 {lab=out}
N 230 90 410 90 {lab=b}
N 410 90 410 130 {lab=b}
N 410 130 410 140 {lab=b}
N 410 140 550 140 {lab=b}
N 590 -190 590 -150 {lab=out}
N 590 -150 590 -130 {lab=out}
N -0 170 0 210 {lab=vss}
N 230 170 230 210 {lab=vss}
N 590 170 590 210 {lab=vss}
N 560 -40 590 -40 {lab=out}
N 490 -70 520 -70 {lab=cz}
N 490 -70 490 -10 {lab=cz}
N 490 -10 520 -10 {lab=cz}
N 490 -40 520 -40 {lab=cz}
N 430 -40 490 -40 {lab=cz}
N 360 -40 370 -40 {lab=b}
N 360 -40 360 90 {lab=b}
N 270 -10 310 -10 {lab=inp}
N -80 -10 -40 -10 {lab=inn}
N 60 -210 80 -210 {lab=pb}
N 520 -220 550 -220 {lab=pb}
N -30 140 -0 140 {lab=vss}
N -30 140 -30 190 {lab=vss}
N -30 190 -0 190 {lab=vss}
N 230 140 290 140 {lab=vss}
N 290 140 290 180 {lab=vss}
N 230 180 290 180 {lab=vss}
N 0 -10 230 -10 {lab=VDD}
N 120 -40 120 -10 {lab=VDD}
N 120 -270 120 -240 {lab=VDD}
N 590 -280 590 -250 {lab=VDD}
N 590 -80 670 -80 {lab=out}
N 120 -210 160 -210 {lab=VDD}
N 160 -260 160 -210 {lab=VDD}
N 120 -260 160 -260 {lab=VDD}
N 590 -220 620 -220 {lab=VDD}
N 620 -270 620 -220 {lab=VDD}
N 590 -270 620 -270 {lab=VDD}
N 590 140 650 140 {lab=vss}
N 650 140 650 190 {lab=vss}
N 590 190 650 190 {lab=vss}
N -320 -280 -290 -280 {lab=VDD}
N -290 -300 -290 -280 {lab=VDD}
N -320 -240 -290 -240 {lab=VSS}
N -200 -280 -160 -280 {lab=pb}
N -200 -160 -160 -160 {lab=out}
N -200 -200 -160 -200 {lab=inn}
N -200 -240 -160 -240 {lab=inp}
N -290 -240 -280 -240 {lab=VSS}
N 0 210 10 210 {lab=vss}
N 220 210 230 210 {lab=vss}
N 580 210 590 210 {lab=vss}
C {pmos4_p_cp8d.sym} -20 -10 0 0 {name=M3
W=200u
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
C {pmos4_p_cp8d.sym} 250 -10 0 1 {name=M1
W=200u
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
C {nmos4_n_cp8d.sym} 20 140 0 1 {name=M4
W=120u
L=15u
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
C {nmos4_n_cp8d.sym} 210 140 0 0 {name=M2
W=120u
L=15u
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
C {pmos4_p_cp8d.sym} 100 -210 0 0 {name=M5
W=40u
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
C {nmos4_n_cp8d.sym} 570 140 0 0 {name=M6
W=256u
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
C {pmos4_p_cp8d.sym} 570 -220 0 0 {name=M7
W=160u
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
C {pmos4_p_cp8d.sym} 540 -40 0 1 {name=MCC
W=42u
L=42u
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
C {res2_rpp_cp8d.sym} 400 -40 3 0 {name=Rz
W=4u
L=1428u
model=RPP
mult=1
spiceprefix=X
}
C {lab_wire.sym} 70 -100 0 0 {name=p1 sig_type=std_logic lab=t}
C {lab_wire.sym} 310 -10 0 1 {name=p2 sig_type=std_logic lab=inp}
C {lab_wire.sym} -80 -10 0 0 {name=p3 sig_type=std_logic lab=inn}
C {lab_wire.sym} 60 -210 0 0 {name=p4 sig_type=std_logic lab=pb}
C {lab_wire.sym} 520 -220 0 0 {name=p5 sig_type=std_logic lab=pb}
C {vdd.sym} 120 -40 0 0 {name=l4 lab=VDD}
C {vdd.sym} 120 -270 0 0 {name=l5 lab=VDD}
C {vdd.sym} 590 -280 0 0 {name=l6 lab=VDD}
C {lab_wire.sym} 10 90 0 1 {name=p6 sig_type=std_logic lab=a}
C {lab_wire.sym} 250 90 0 1 {name=p7 sig_type=std_logic lab=b
}
C {lab_wire.sym} 460 -40 0 1 {name=p8 sig_type=std_logic lab=cz
}
C {lab_wire.sym} 670 -80 0 1 {name=p9 sig_type=std_logic lab=out
}
C {iopin.sym} -320 -280 0 1 {name=p10 lab=VDD}
C {iopin.sym} -320 -240 0 1 {name=p11 lab=VSS}
C {iopin.sym} -200 -280 0 1 {name=p12 lab=pb}
C {iopin.sym} -200 -240 0 1 {name=p13 lab=inp}
C {iopin.sym} -200 -200 0 1 {name=p14 lab=inn}
C {vdd.sym} -290 -300 0 0 {name=l7 lab=VDD}
C {lab_wire.sym} -160 -280 0 1 {name=p16 sig_type=std_logic lab=pb}
C {iopin.sym} -200 -160 0 1 {name=p15 lab=out}
C {lab_wire.sym} -160 -240 0 1 {name=p17 sig_type=std_logic lab=inp}
C {lab_wire.sym} -160 -200 0 1 {name=p18 sig_type=std_logic lab=inn}
C {lab_wire.sym} -160 -160 0 1 {name=p19 sig_type=std_logic lab=out
}
C {lab_wire.sym} -280 -240 0 1 {name=p20 sig_type=std_logic lab=vss}
C {lab_wire.sym} 10 210 0 1 {name=p21 sig_type=std_logic lab=vss}
C {lab_wire.sym} 220 210 0 0 {name=p22 sig_type=std_logic lab=vss}
C {lab_wire.sym} 580 210 0 0 {name=p23 sig_type=std_logic lab=vss}
