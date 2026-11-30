v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 60 40 80 {lab=#net1}
N 40 80 260 80 {lab=#net1}
N 260 60 260 80 {lab=#net1}
N 150 80 150 110 {lab=#net1}
N 40 -90 40 -10 {lab=o1b}
N 40 -10 40 -0 {lab=o1b}
N 260 -90 260 0 {lab=o1}
N 80 -120 220 -120 {lab=o1b}
N 40 -70 100 -70 {lab=o1b}
N 100 -120 100 -70 {lab=o1b}
N 480 -150 480 20 {lab=o2}
N 480 20 480 40 {lab=o2}
N 710 -50 710 40 {lab=out}
N 650 -80 670 -80 {lab=o2}
N 650 -80 650 70 {lab=o2}
N 650 70 670 70 {lab=o2}
N 260 -40 370 -40 {lab=o1}
N 370 -180 370 -40 {lab=o1}
N 370 -180 440 -180 {lab=o1}
N 480 -20 650 -20 {lab=o2}
N 480 -240 480 -210 {lab=VDD}
N 40 -190 40 -150 {lab=VDD}
N 30 -120 40 -120 {lab=VDD}
N 30 -170 30 -120 {lab=VDD}
N 30 -170 40 -170 {lab=VDD}
N 260 -120 270 -120 {lab=VDD}
N 270 -160 270 -120 {lab=VDD}
N 260 -160 270 -160 {lab=VDD}
N 260 -180 260 -150 {lab=VDD}
N 480 -180 490 -180 {lab=VDD}
N 490 -230 490 -180 {lab=VDD}
N 480 -230 490 -230 {lab=VDD}
N 710 -150 710 -110 {lab=VDD}
N 710 -80 720 -80 {lab=VDD}
N 720 -130 720 -80 {lab=VDD}
N 710 -130 720 -130 {lab=VDD}
N 40 30 70 30 {lab=0}
N 70 0 70 30 {lab=0}
N 70 -0 90 -0 {lab=0}
N 90 -0 90 10 {lab=0}
N 200 0 200 10 {lab=0}
N 200 0 220 0 {lab=0}
N 220 -0 220 30 {lab=0}
N 220 30 260 30 {lab=0}
N 150 170 150 190 {lab=0}
N 150 140 160 140 {lab=0}
N 160 140 160 180 {lab=0}
N 150 180 160 180 {lab=0}
N 480 100 480 130 {lab=0}
N 480 70 490 70 {lab=0}
N 490 70 490 120 {lab=0}
N 480 120 490 120 {lab=0}
N 710 100 710 130 {lab=0}
N 710 70 720 70 {lab=0}
N 720 70 720 120 {lab=0}
N 710 120 720 120 {lab=0}
N 710 -10 750 -10 {lab=out}
N 80 140 110 140 {lab=nb}
N 400 70 440 70 {lab=nb}
N 300 30 330 30 {lab=inn}
N -30 30 -0 30 {lab=inp}
N 50 -400 70 -400 {lab=inp}
N 50 -350 70 -350 {lab=inn}
N 150 -400 170 -400 {lab=nb}
N 150 -350 170 -350 {lab=out}
N 270 -400 290 -400 {lab=inp}
N 270 -350 290 -350 {lab=VSS}
C {nmos4_n_cp8d.sym} 20 30 0 0 {name=M1
W=20u
L=2u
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
C {nmos4_n_cp8d.sym} 280 30 0 1 {name=M2
W=20u
L=2u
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
C {nmos4_n_cp8d.sym} 130 140 0 0 {name=MT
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
C {pmos4_p_cp8d.sym} 60 -120 0 1 {name=M3
W=10u
L=2u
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
C {pmos4_p_cp8d.sym} 240 -120 0 0 {name=M4
W=10u
L=2u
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
C {pmos4_p_cp8d.sym} 460 -180 0 0 {name=M5
W=20u
L=1u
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
C {nmos4_n_cp8d.sym} 460 70 0 0 {name=M6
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
C {pmos4_p_cp8d.sym} 690 -80 0 0 {name=MIP
W=8u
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
C {nmos4_n_cp8d.sym} 690 70 0 0 {name=MIN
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
C {vdd.sym} 40 -190 0 0 {name=l1 lab=VDD}
C {vdd.sym} 260 -180 0 0 {name=l2 lab=VDD}
C {vdd.sym} 480 -240 0 0 {name=l3 lab=VDD}
C {vdd.sym} 710 -150 0 0 {name=l4 lab=VDD}
C {gnd.sym} 150 190 0 0 {name=l5 lab=0}
C {gnd.sym} 90 10 0 0 {name=l6 lab=0}
C {gnd.sym} 200 10 0 0 {name=l7 lab=0}
C {gnd.sym} 480 130 0 0 {name=l8 lab=0}
C {gnd.sym} 710 130 0 0 {name=l9 lab=0}
C {lab_wire.sym} 40 -70 0 1 {name=p1 sig_type=std_logic lab=o1b}
C {lab_wire.sym} 260 -40 0 1 {name=p2 sig_type=std_logic lab=o1}
C {lab_wire.sym} 480 -20 0 1 {name=p3 sig_type=std_logic lab=o2}
C {lab_wire.sym} 750 -10 0 1 {name=p4 sig_type=std_logic lab=out}
C {lab_wire.sym} 80 140 0 0 {name=p5 sig_type=std_logic lab=nb}
C {lab_wire.sym} 400 70 0 0 {name=p6 sig_type=std_logic lab=nb}
C {lab_wire.sym} 330 30 0 1 {name=p7 sig_type=std_logic lab=inn}
C {lab_wire.sym} -30 30 0 0 {name=p8 sig_type=std_logic lab=inp}
C {iopin.sym} 50 -400 0 1 {name=p9 lab=inp}
C {lab_wire.sym} 70 -400 0 1 {name=p10 sig_type=std_logic lab=inp}
C {lab_wire.sym} 70 -350 0 1 {name=p11 sig_type=std_logic lab=inn}
C {iopin.sym} 50 -350 0 1 {name=p12 lab=inn}
C {lab_wire.sym} 170 -400 0 1 {name=p13 sig_type=std_logic lab=nb}
C {iopin.sym} 150 -400 0 1 {name=p14 lab=nb}
C {lab_wire.sym} 170 -350 0 1 {name=p15 sig_type=std_logic lab=out}
C {iopin.sym} 150 -350 0 1 {name=p16 lab=out}
C {iopin.sym} 270 -400 0 1 {name=p17 lab=VDD}
C {iopin.sym} 270 -350 0 1 {name=p18 lab=VSS}
C {vdd.sym} 290 -400 0 0 {name=l10 lab=VDD}
C {gnd.sym} 290 -350 0 0 {name=l11 lab=0}
