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
N 710 -310 710 -270 {lab=VDD}
N 710 -240 720 -240 {lab=VDD}
N 720 -290 720 -240 {lab=VDD}
N 710 -290 720 -290 {lab=VDD}
N 40 30 70 30 {lab=vss}
N 220 30 260 30 {lab=vss}
N 150 170 150 190 {lab=vss}
N 150 140 160 140 {lab=vss}
N 160 140 160 180 {lab=vss}
N 150 180 160 180 {lab=vss}
N 480 100 480 130 {lab=vss}
N 480 70 490 70 {lab=vss}
N 490 70 490 120 {lab=vss}
N 480 120 490 120 {lab=vss}
N 710 210 710 240 {lab=vss}
N 710 180 720 180 {lab=vss}
N 720 180 720 230 {lab=vss}
N 710 230 720 230 {lab=vss}
N 80 140 110 140 {lab=nb}
N 400 70 440 70 {lab=nb}
N 300 30 330 30 {lab=inn}
N -30 30 -0 30 {lab=inp}
N 50 -400 70 -400 {lab=inp}
N 50 -350 70 -350 {lab=inn}
N 150 -400 170 -400 {lab=nb}
N 150 -350 170 -350 {lab=out}
N 270 -400 290 -400 {lab=VDD}
N 270 -350 290 -350 {lab=VSS}
N 710 -210 710 -170 {lab=#net2}
N 660 -240 670 -240 {lab=o2}
N 660 -240 660 -140 {lab=o2}
N 660 -140 670 -140 {lab=o2}
N 650 -20 660 -20 {lab=o2}
N 660 -140 660 -20 {lab=o2}
N 710 -140 780 -140 {lab=VDD}
N 710 90 710 120 {lab=#net3}
N 710 60 740 60 {lab=vss}
N 710 120 710 150 {lab=#net3}
N 710 -110 710 30 {lab=out}
N 660 -20 660 180 {lab=o2}
N 660 180 670 180 {lab=o2}
N 660 60 670 60 {lab=o2}
N 710 -40 1000 -40 {lab=out}
N 910 60 950 60 {lab=vss}
N 710 120 910 120 {lab=#net3}
N 910 90 910 120 {lab=#net3}
N 840 60 870 60 {lab=out}
N 840 -40 840 60 {lab=out}
N 840 -140 870 -140 {lab=out}
N 840 -140 840 -40 {lab=out}
N 910 -110 910 -100 {lab=vss}
N 910 -140 970 -140 {lab=VDD}
N 970 -150 970 -140 {lab=VDD}
N 710 -190 910 -190 {lab=#net2}
N 910 -190 910 -170 {lab=#net2}
N 910 20 910 30 {lab=VDD}
N 290 -350 300 -350 {lab=VSS}
N 70 30 80 30 {lab=vss}
N 210 30 220 30 {lab=vss}
N 140 200 150 200 {lab=vss}
N 150 190 150 200 {lab=vss}
N 470 130 480 130 {lab=vss}
N 700 250 710 250 {lab=vss}
N 710 240 710 250 {lab=vss}
N 740 60 750 60 {lab=vss}
N 950 60 960 60 {lab=vss}
N 900 -80 910 -80 {lab=vss}
N 910 -100 910 -80 {lab=vss}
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
C {pmos4_p_cp8d.sym} 690 -240 0 0 {name=MIP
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
C {nmos4_n_cp8d.sym} 690 180 0 0 {name=MSN1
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
C {vdd.sym} 710 -310 0 0 {name=l4 lab=VDD}
C {lab_wire.sym} 40 -70 0 1 {name=p1 sig_type=std_logic lab=o1b}
C {lab_wire.sym} 260 -40 0 1 {name=p2 sig_type=std_logic lab=o1}
C {lab_wire.sym} 480 -20 0 1 {name=p3 sig_type=std_logic lab=o2}
C {lab_wire.sym} 1000 -40 0 1 {name=p4 sig_type=std_logic lab=out}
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
C {pmos4_p_cp8d.sym} 690 -140 0 0 {name=MIP1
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
C {vdd.sym} 780 -140 0 0 {name=l12 lab=VDD}
C {nmos4_n_cp8d.sym} 690 60 0 0 {name=MSN2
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
C {pmos4_p_cp8d.sym} 890 -140 0 0 {name=MSPF
W=16u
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
C {nmos4_n_cp8d.sym} 890 60 0 0 {name=MSNF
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
model=n
spiceprefix=M
}
C {vdd.sym} 970 -150 0 0 {name=l16 lab=VDD}
C {vdd.sym} 910 20 0 0 {name=l17 lab=VDD}
C {lab_wire.sym} 300 -350 0 1 {name=p19 sig_type=std_logic lab=vss}
C {lab_wire.sym} 80 30 0 1 {name=p20 sig_type=std_logic lab=vss}
C {lab_wire.sym} 210 30 0 0 {name=p21 sig_type=std_logic lab=vss}
C {lab_wire.sym} 140 200 0 0 {name=p22 sig_type=std_logic lab=vss}
C {lab_wire.sym} 470 130 0 0 {name=p23 sig_type=std_logic lab=vss}
C {lab_wire.sym} 700 250 0 0 {name=p24 sig_type=std_logic lab=vss}
C {lab_wire.sym} 750 60 0 1 {name=p25 sig_type=std_logic lab=vss}
C {lab_wire.sym} 960 60 0 1 {name=p26 sig_type=std_logic lab=vss}
C {lab_wire.sym} 900 -80 0 0 {name=p27 sig_type=std_logic lab=vss}
