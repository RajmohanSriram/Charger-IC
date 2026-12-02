v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 110 190 110 210 {lab=#net1}
N 110 160 290 160 {lab=#net1}
N 290 190 290 210 {lab=#net1}
N 110 160 110 190 {lab=#net1}
N 290 160 290 190 {lab=#net1}
N 200 130 200 160 {lab=#net1}
N 110 270 110 390 {lab=o1b}
N 290 270 290 390 {lab=o1}
N 150 420 250 420 {lab=o1b}
N 110 360 180 360 {lab=o1b}
N 180 360 180 420 {lab=o1b}
N 550 190 550 390 {lab=o2}
N 290 330 420 330 {lab=o1}
N 420 330 420 420 {lab=o1}
N 420 420 510 420 {lab=o1}
N 780 220 780 320 {lab=out}
N 200 30 200 70 {lab=VDD}
N 550 90 550 130 {lab=VDD}
N 780 100 780 160 {lab=VDD}
N 200 100 210 100 {lab=VDD}
N 210 60 210 100 {lab=VDD}
N 200 60 210 60 {lab=VDD}
N 550 160 560 160 {lab=VDD}
N 560 110 560 160 {lab=VDD}
N 550 110 560 110 {lab=VDD}
N 780 190 790 190 {lab=VDD}
N 790 140 790 190 {lab=VDD}
N 780 140 790 140 {lab=VDD}
N 110 450 110 480 {lab=vss}
N 100 420 110 420 {lab=vss}
N 100 420 100 460 {lab=vss}
N 100 460 110 460 {lab=vss}
N 290 450 290 480 {lab=vss}
N 290 420 300 420 {lab=vss}
N 300 420 300 460 {lab=vss}
N 290 460 300 460 {lab=vss}
N 550 450 550 480 {lab=vss}
N 550 420 560 420 {lab=vss}
N 560 420 560 470 {lab=vss}
N 550 470 560 470 {lab=vss}
N 780 380 780 410 {lab=vss}
N 780 350 790 350 {lab=vss}
N 790 350 790 390 {lab=vss}
N 780 390 790 390 {lab=vss}
N 110 240 290 240 {lab=VDD}
N 200 210 200 240 {lab=VDD}
N 20 240 70 240 {lab=inp}
N 330 240 380 240 {lab=inn}
N 740 190 740 350 {lab=o2}
N 550 270 740 270 {lab=o2}
N 780 270 830 270 {lab=out}
N 130 100 160 100 {lab=pb}
N 480 160 510 160 {lab=pb}
N 70 -70 90 -70 {lab=VDD}
N 90 -80 90 -70 {lab=VDD}
N 180 -70 200 -70 {lab=VSS}
N 300 -70 320 -70 {lab=inp}
N 410 -70 430 -70 {lab=inn}
N 540 -70 560 -70 {lab=o2}
N 650 -70 670 -70 {lab=out}
N 760 -70 780 -70 {lab=pb}
N 100 490 110 490 {lab=vss}
N 110 480 110 490 {lab=vss}
N 280 490 290 490 {lab=vss}
N 290 480 290 490 {lab=vss}
N 540 490 550 490 {lab=vss}
N 550 480 550 490 {lab=vss}
N 770 420 780 420 {lab=vss}
N 780 410 780 420 {lab=vss}
N 200 -70 210 -70 {lab=VSS}
C {pmos4_p_cp8d.sym} 180 100 0 0 {name=MT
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
C {pmos4_p_cp8d.sym} 90 240 0 0 {name=M1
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
model=p
spiceprefix=M
}
C {pmos4_p_cp8d.sym} 310 240 0 1 {name=M2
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
model=p
spiceprefix=M
}
C {nmos4_n_cp8d.sym} 130 420 0 1 {name=M4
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
model=n
spiceprefix=M
}
C {nmos4_n_cp8d.sym} 270 420 0 0 {name=M5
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
model=n
spiceprefix=M
}
C {pmos4_p_cp8d.sym} 530 160 0 0 {name=M6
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
C {nmos4_n_cp8d.sym} 530 420 0 0 {name=M7
W=10u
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
C {pmos4_p_cp8d.sym} 760 190 0 0 {name=MIP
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
C {nmos4_n_cp8d.sym} 760 350 0 0 {name=MIN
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
C {vdd.sym} 200 30 0 0 {name=l1 lab=VDD}
C {vdd.sym} 550 90 0 0 {name=l2 lab=VDD}
C {vdd.sym} 780 100 0 0 {name=l3 lab=VDD}
C {vdd.sym} 200 210 0 0 {name=l8 lab=VDD}
C {lab_wire.sym} 20 240 0 0 {name=p1 sig_type=std_logic lab=inp}
C {lab_wire.sym} 380 240 0 1 {name=p2 sig_type=std_logic lab=inn}
C {lab_wire.sym} 120 360 0 1 {name=p3 sig_type=std_logic lab=o1b}
C {lab_wire.sym} 300 330 0 1 {name=p4 sig_type=std_logic lab=o1}
C {lab_wire.sym} 580 270 0 1 {name=p5 sig_type=std_logic lab=o2}
C {lab_wire.sym} 830 270 0 1 {name=p6 sig_type=std_logic lab=out}
C {lab_wire.sym} 130 100 0 0 {name=p7 sig_type=std_logic lab=pb}
C {lab_wire.sym} 480 160 0 0 {name=p8 sig_type=std_logic lab=pb}
C {iopin.sym} 70 -70 0 1 {name=p9 lab=VDD}
C {iopin.sym} 180 -70 0 1 {name=p10 lab=VSS}
C {iopin.sym} 300 -70 0 1 {name=p11 lab=inp}
C {vdd.sym} 90 -80 0 0 {name=l9 lab=VDD}
C {lab_wire.sym} 320 -70 0 1 {name=p12 sig_type=std_logic lab=inp}
C {iopin.sym} 410 -70 0 1 {name=p13 lab=inn}
C {lab_wire.sym} 430 -70 0 1 {name=p14 sig_type=std_logic lab=inn}
C {iopin.sym} 540 -70 0 1 {name=p15 lab=o2}
C {lab_wire.sym} 560 -70 0 1 {name=p16 sig_type=std_logic lab=o2}
C {iopin.sym} 650 -70 0 1 {name=p17 lab=out}
C {lab_wire.sym} 670 -70 0 1 {name=p18 sig_type=std_logic lab=out}
C {iopin.sym} 760 -70 0 1 {name=p19 lab=pb}
C {lab_wire.sym} 780 -70 0 1 {name=p20 sig_type=std_logic lab=pb}
C {lab_wire.sym} 100 490 0 0 {name=p21 sig_type=std_logic lab=vss}
C {lab_wire.sym} 280 490 0 0 {name=p22 sig_type=std_logic lab=vss}
C {lab_wire.sym} 540 490 0 0 {name=p23 sig_type=std_logic lab=vss}
C {lab_wire.sym} 770 420 0 0 {name=p24 sig_type=std_logic lab=vss}
C {lab_wire.sym} 210 -70 0 1 {name=p25 sig_type=std_logic lab=vss}
