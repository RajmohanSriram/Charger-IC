v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 230 0 230 130 {lab=d2}
N 10 0 10 130 {lab=d1}
N 10 190 10 280 {lab=s1}
N 10 280 50 280 {lab=s1}
N -150 -30 -30 -30 {lab=d1}
N 270 -30 360 -30 {lab=d2}
N 50 280 90 280 {lab=s1}
N 150 280 230 280 {lab=s2}
N 230 190 230 280 {lab=s2}
N 10 280 10 340 {lab=s1}
N 230 280 230 340 {lab=s2}
N -190 0 -190 260 {lab=y}
N -340 240 -340 260 {lab=y}
N -340 240 -190 240 {lab=y}
N -370 300 -370 360 {lab=0}
N -370 360 -320 360 {lab=0}
N -320 360 -310 360 {lab=0}
N -310 300 -310 360 {lab=0}
N -340 300 -340 360 {lab=0}
N -150 290 -120 290 {lab=d3}
N 400 0 400 250 {lab=d3}
N 440 280 520 280 {lab=d3}
N -70 370 -30 370 {lab=nb}
N 270 370 310 370 {lab=nb}
N 270 160 310 160 {lab=inn}
N -70 160 -30 160 {lab=inp}
N -70 -30 -70 40 {lab=d1}
N -70 40 10 40 {lab=d1}
N 310 -30 310 30 {lab=d2}
N 230 30 310 30 {lab=d2}
N 400 190 460 190 {lab=d3}
N 460 190 460 280 {lab=d3}
N -340 360 -340 420 {lab=0}
N -190 320 -190 350 {lab=0}
N -220 290 -190 290 {lab=0}
N -220 290 -220 340 {lab=0}
N -220 340 -190 340 {lab=0}
N 10 400 10 430 {lab=0}
N 10 370 60 370 {lab=0}
N 60 370 60 410 {lab=0}
N 10 410 60 410 {lab=0}
N 200 370 230 370 {lab=0}
N 200 370 200 410 {lab=0}
N 200 410 230 410 {lab=0}
N 230 410 230 430 {lab=0}
N 230 400 230 410 {lab=0}
N 400 310 400 340 {lab=0}
N 370 280 400 280 {lab=0}
N 370 280 370 320 {lab=0}
N 370 320 400 320 {lab=0}
N 10 160 40 160 {lab=0}
N 40 160 40 200 {lab=0}
N 200 160 230 160 {lab=0}
N 200 160 200 200 {lab=0}
N -190 -110 -190 -60 {lab=VDD}
N 10 -110 10 -60 {lab=VDD}
N 230 -110 230 -60 {lab=VDD}
N 400 -110 400 -60 {lab=VDD}
N -220 -30 -190 -30 {lab=VDD}
N -220 -80 -220 -30 {lab=VDD}
N -220 -80 -190 -80 {lab=VDD}
N 10 -30 40 -30 {lab=VDD}
N 40 -80 40 -30 {lab=VDD}
N 10 -80 40 -80 {lab=VDD}
N 200 -30 230 -30 {lab=VDD}
N 200 -80 200 -30 {lab=VDD}
N 200 -80 230 -80 {lab=VDD}
N 400 -30 430 -30 {lab=VDD}
N 430 -80 430 -30 {lab=VDD}
N 400 -80 430 -80 {lab=VDD}
N -230 -210 -200 -210 {lab=VDD}
N -200 -220 -200 -210 {lab=VDD}
N -110 -210 -90 -210 {lab=GND}
N -90 -210 -90 -200 {lab=GND}
N 10 -210 30 -210 {lab=inp}
N 130 -210 150 -210 {lab=inn}
N 260 -210 290 -210 {lab=nb}
N 370 -210 400 -210 {lab=y}
C {pmos4_p_cp8d.sym} -10 -30 0 0 {name=M3
W=20u
L=8u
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
C {nmos4_n_cp8d.sym} -10 160 0 0 {name=M1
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
C {pmos4_p_cp8d.sym} 250 -30 0 1 {name=M3B
W=20u
L=8u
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
C {nmos4_n_cp8d.sym} 250 160 0 1 {name=M2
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
C {pmos4_p_cp8d.sym} -170 -30 0 1 {name=M5
W=20u
L=8u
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
C {pmos4_p_cp8d.sym} 380 -30 0 0 {name=M4B
W=20u
L=8u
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
C {res2_rnw_cp8d.sym} 120 280 3 0 {name=R3
W=10u
L=30u
model=RNW
mult=1
spiceprefix=X
}
C {nmos4_n_cp8d.sym} -10 370 0 0 {name=MT1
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
C {nmos4_n_cp8d.sym} 250 370 0 1 {name=MT2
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
C {pmos4_p_cp8d.sym} -340 280 3 1 {name=MCL
W=30u
L=30u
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
C {nmos4_n_cp8d.sym} -170 290 0 1 {name=M6
W=10u
L=8u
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
C {nmos4_n_cp8d.sym} 420 280 0 1 {name=M4
W=10u
L=8u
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
C {lab_wire.sym} -190 160 0 0 {name=p1 sig_type=std_logic lab=y}
C {lab_wire.sym} -120 290 0 1 {name=p2 sig_type=std_logic lab=d3}
C {lab_wire.sym} -70 370 0 0 {name=p3 sig_type=std_logic lab=nb}
C {lab_wire.sym} 310 370 0 1 {name=p4 sig_type=std_logic lab=nb}
C {lab_wire.sym} -70 160 0 0 {name=p5 sig_type=std_logic lab=inp}
C {lab_wire.sym} 310 160 0 1 {name=p6 sig_type=std_logic lab=inn}
C {lab_wire.sym} 30 280 0 0 {name=p7 sig_type=std_logic lab=s1}
C {lab_wire.sym} 210 280 0 1 {name=p8 sig_type=std_logic lab=s2}
C {lab_wire.sym} 10 40 0 1 {name=p9 sig_type=std_logic lab=d1}
C {lab_wire.sym} 230 30 0 0 {name=p10 sig_type=std_logic lab=d2}
C {lab_wire.sym} 400 100 0 1 {name=p11 sig_type=std_logic lab=d3}
C {lab_wire.sym} 520 280 0 1 {name=p12 sig_type=std_logic lab=d3}
C {gnd.sym} -340 420 0 0 {name=l1 lab=0}
C {gnd.sym} -190 350 0 0 {name=l2 lab=0}
C {gnd.sym} 10 430 0 0 {name=l3 lab=0}
C {gnd.sym} 230 430 0 0 {name=l4 lab=0}
C {gnd.sym} 400 340 0 0 {name=l5 lab=0}
C {gnd.sym} 40 200 0 0 {name=l6 lab=0}
C {gnd.sym} 200 200 0 0 {name=l7 lab=0}
C {vdd.sym} -190 -110 0 0 {name=l8 lab=VDD}
C {vdd.sym} 10 -110 0 0 {name=l9 lab=VDD}
C {vdd.sym} 230 -110 0 0 {name=l10 lab=VDD}
C {vdd.sym} 400 -110 0 0 {name=l11 lab=VDD}
C {iopin.sym} -230 -210 0 1 {name=p13 lab=VDD}
C {iopin.sym} -110 -210 0 1 {name=p14 lab=GND}
C {iopin.sym} 10 -210 0 1 {name=p15 lab=inp}
C {iopin.sym} 130 -210 0 1 {name=p16 lab=inn}
C {iopin.sym} 260 -210 0 1 {name=p17 lab=nb}
C {vdd.sym} -200 -220 0 0 {name=l12 lab=VDD}
C {gnd.sym} -90 -200 0 0 {name=l13 lab=0}
C {lab_wire.sym} 30 -210 0 1 {name=p18 sig_type=std_logic lab=inp}
C {lab_wire.sym} 150 -210 0 1 {name=p19 sig_type=std_logic lab=inn}
C {lab_wire.sym} 290 -210 0 1 {name=p20 sig_type=std_logic lab=nb}
C {iopin.sym} 370 -210 0 1 {name=p21 lab=y}
C {lab_wire.sym} 400 -210 0 1 {name=p22 sig_type=std_logic lab=y}
