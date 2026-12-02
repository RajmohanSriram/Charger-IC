v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {~26.6 kohm} 90 340 0 0 0.4 0.4 {}
T {5 uA sink} 560 270 0 0 0.4 0.4 {}
T {Both caps 
~12pF} 1360 80 0 0 0.4 0.4 {}
N 110 10 370 10 {lab=pb}
N 110 220 370 220 {lab=nb}
N 410 40 410 190 {lab=nb}
N 70 40 70 190 {lab=pb}
N 70 120 200 120 {lab=pb}
N 200 10 200 120 {lab=pb}
N 320 120 410 120 {lab=nb}
N 320 120 320 220 {lab=nb}
N 70 -60 70 -20 {lab=VDD}
N 410 -60 410 -20 {lab=VDD}
N 40 10 70 10 {lab=VDD}
N 40 -40 40 10 {lab=VDD}
N 40 -40 70 -40 {lab=VDD}
N 410 10 440 10 {lab=VDD}
N 440 -40 440 10 {lab=VDD}
N 410 -40 440 -40 {lab=VDD}
N 410 250 410 310 {lab=vss}
N 40 220 70 220 {lab=vss}
N 40 220 40 280 {lab=vss}
N 410 220 440 220 {lab=vss}
N 440 220 440 270 {lab=vss}
N 410 270 440 270 {lab=vss}
N 70 250 70 280 {lab=#net1}
N 70 340 70 370 {lab=vss}
N 40 280 40 350 {lab=vss}
N 40 350 70 350 {lab=vss}
N 660 250 660 310 {lab=vss}
N 660 220 690 220 {lab=vss}
N 690 220 690 270 {lab=vss}
N 660 270 690 270 {lab=vss}
N 900 250 900 310 {lab=vss}
N 900 220 930 220 {lab=vss}
N 930 220 930 270 {lab=vss}
N 900 270 930 270 {lab=vss}
N 1150 240 1150 300 {lab=vss}
N 1150 210 1180 210 {lab=vss}
N 1180 210 1180 260 {lab=vss}
N 1150 260 1180 260 {lab=vss}
N 900 -30 900 10 {lab=VDD}
N 900 40 930 40 {lab=VDD}
N 930 -10 930 40 {lab=VDD}
N 900 -10 930 -10 {lab=VDD}
N 900 70 900 190 {lab=sx}
N 840 40 840 70 {lab=vss}
N 840 40 860 40 {lab=vss}
N 900 140 1020 140 {lab=sx}
N 1020 140 1020 210 {lab=sx}
N 1020 210 1110 210 {lab=sx}
N 590 220 620 220 {lab=nb}
N 830 220 860 220 {lab=nb}
N 1150 150 1150 180 {lab=pb}
N 1380 240 1380 300 {lab=vss}
N 1460 210 1460 260 {lab=vss}
N 1380 280 1410 280 {lab=vss}
N 1310 210 1340 210 {lab=nb}
N 1460 180 1460 210 {lab=vss}
N 1380 170 1410 170 {lab=vss}
N 1360 -60 1360 -20 {lab=VDD}
N 1440 -40 1440 10 {lab=VDD}
N 1360 -50 1390 -50 {lab=VDD}
N 1300 10 1320 10 {lab=pb}
N 1360 50 1390 50 {lab=VDD}
N 1440 10 1440 40 {lab=VDD}
N 630 130 660 130 {lab=ib_bg}
N 660 130 660 190 {lab=ib_bg}
N 1390 -50 1440 -50 {lab=VDD}
N 1440 -50 1440 -40 {lab=VDD}
N 1390 50 1440 50 {lab=VDD}
N 1360 10 1400 10 {lab=VDD}
N 1400 -30 1400 10 {lab=VDD}
N 1360 -30 1400 -30 {lab=VDD}
N 1410 170 1460 170 {lab=vss}
N 1410 280 1460 280 {lab=vss}
N 1380 210 1420 210 {lab=vss}
N 1420 210 1430 210 {lab=vss}
N 1430 210 1430 260 {lab=vss}
N 1460 170 1460 180 {lab=vss}
N 1380 170 1380 180 {lab=vss}
N 1440 40 1440 50 {lab=VDD}
N 1360 40 1360 50 {lab=VDD}
N 1380 260 1430 260 {lab=vss}
N 1460 260 1460 280 {lab=vss}
N -130 -20 -110 -20 {lab=nb}
N -130 -60 -110 -60 {lab=pb}
N -260 -60 -240 -60 {lab=VDD}
N -240 -70 -240 -60 {lab=VDD}
N -260 -20 -240 -20 {lab=VSS}
N 60 390 70 390 {lab=vss}
N 70 370 70 390 {lab=vss}
N 400 310 410 310 {lab=vss}
N 650 310 660 310 {lab=vss}
N 890 310 900 310 {lab=vss}
N 1140 300 1150 300 {lab=vss}
N 1370 300 1380 300 {lab=vss}
N 830 70 840 70 {lab=vss}
N -240 -20 -230 -20 {lab=VSS}
C {pmos4_p_cp8d.sym} 90 10 0 1 {name=MP1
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
model=p
spiceprefix=M
}
C {pmos4_p_cp8d.sym} 390 10 0 0 {name=MP2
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
model=p
spiceprefix=M
}
C {nmos4_n_cp8d.sym} 90 220 0 1 {name=MN2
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
model=n
spiceprefix=M
}
C {nmos4_n_cp8d.sym} 390 220 0 0 {name=MN1
W=10u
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
C {vdd.sym} 410 -60 0 0 {name=l1 lab=VDD}
C {vdd.sym} 70 -60 0 0 {name=l2 lab=VDD}
C {res2_rpp_cp8d.sym} 70 310 0 0 {name=XRB
W=2u
L=1900u
model=RPP
mult=1
spiceprefix=X
}
C {nmos4_n_cp8d.sym} 640 220 0 0 {name=MO1
W=10u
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
C {nmos4_n_cp8d.sym} 880 220 0 0 {name=Ms2
W=4u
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
C {nmos4_n_cp8d.sym} 1130 210 0 0 {name=Ms3
W=2u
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
C {pmos4_p_cp8d.sym} 880 40 0 0 {name=Msp
W=2u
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
C {vdd.sym} 900 -30 0 0 {name=l8 lab=VDD}
C {lab_wire.sym} 200 220 0 0 {name=p1 sig_type=std_logic lab=nb}
C {lab_wire.sym} 290 10 0 0 {name=p2 sig_type=std_logic lab=pb
}
C {lab_wire.sym} 590 220 0 0 {name=p3 sig_type=std_logic lab=nb}
C {lab_wire.sym} 830 220 0 0 {name=p4 sig_type=std_logic lab=nb}
C {lab_wire.sym} 1150 150 0 0 {name=p5 sig_type=std_logic lab=pb
}
C {nmos4_n_cp8d.sym} 1360 210 0 0 {name=MCN
W=80u
L=80u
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
C {lab_wire.sym} 1310 210 0 0 {name=p6 sig_type=std_logic lab=nb}
C {pmos4_p_cp8d.sym} 1340 10 0 0 {name=MCP
W=80u
L=80u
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
C {vdd.sym} 1360 -60 0 0 {name=l11 lab=VDD}
C {lab_wire.sym} 1300 10 0 0 {name=p7 sig_type=std_logic lab=pb
}
C {lab_wire.sym} 930 140 0 0 {name=p9 sig_type=std_logic lab=sx}
C {iopin.sym} 630 130 0 1 {name=p8 lab=ib_bg}
C {iopin.sym} -130 -60 0 1 {name=p10 lab=pb}
C {iopin.sym} -130 -20 0 1 {name=p11 lab=nb}
C {iopin.sym} -260 -60 0 1 {name=p12 lab=VDD}
C {iopin.sym} -260 -20 0 1 {name=p13 lab=VSS}
C {lab_wire.sym} -110 -20 0 1 {name=p14 sig_type=std_logic lab=nb}
C {lab_wire.sym} -110 -60 0 1 {name=p15 sig_type=std_logic lab=pb
}
C {vdd.sym} -240 -70 0 0 {name=l12 lab=VDD}
C {lab_wire.sym} 60 390 0 0 {name=p16 sig_type=std_logic lab=vss}
C {lab_wire.sym} 400 310 0 0 {name=p17 sig_type=std_logic lab=vss}
C {lab_wire.sym} 650 310 0 0 {name=p18 sig_type=std_logic lab=vss}
C {lab_wire.sym} 890 310 0 0 {name=p19 sig_type=std_logic lab=vss}
C {lab_wire.sym} 1140 300 0 0 {name=p20 sig_type=std_logic lab=vss}
C {lab_wire.sym} 1370 300 0 0 {name=p21 sig_type=std_logic lab=vss}
C {lab_wire.sym} 830 70 0 0 {name=p22 sig_type=std_logic lab=vss}
C {lab_wire.sym} -230 -20 0 1 {name=p23 sig_type=std_logic lab=vss}
