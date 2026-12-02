v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 240 60 240 190 {lab=d2}
N 20 60 20 190 {lab=d1}
N 20 250 20 340 {lab=s1}
N 20 340 60 340 {lab=s1}
N -140 30 -20 30 {lab=d1}
N 280 30 370 30 {lab=d2}
N 60 340 100 340 {lab=s1}
N 160 340 240 340 {lab=s2}
N 240 250 240 340 {lab=s2}
N 20 340 20 400 {lab=s1}
N 240 340 240 400 {lab=s2}
N -180 60 -180 320 {lab=y}
N -330 300 -330 320 {lab=y}
N -330 300 -180 300 {lab=y}
N -360 360 -360 420 {lab=vss}
N -360 420 -310 420 {lab=vss}
N -310 420 -300 420 {lab=vss}
N -300 360 -300 420 {lab=vss}
N -330 360 -330 420 {lab=vss}
N -140 350 -110 350 {lab=d3}
N 410 60 410 310 {lab=d3}
N 450 340 530 340 {lab=d3}
N -60 430 -20 430 {lab=nb}
N 280 430 320 430 {lab=nb}
N 280 220 320 220 {lab=inn}
N -60 220 -20 220 {lab=inp}
N -60 30 -60 100 {lab=d1}
N -60 100 20 100 {lab=d1}
N 320 30 320 90 {lab=d2}
N 240 90 320 90 {lab=d2}
N 410 250 470 250 {lab=d3}
N 470 250 470 340 {lab=d3}
N -180 380 -180 410 {lab=vss}
N -210 350 -180 350 {lab=vss}
N -210 350 -210 400 {lab=vss}
N -210 400 -180 400 {lab=vss}
N 20 460 20 490 {lab=vss}
N 20 430 70 430 {lab=vss}
N 70 430 70 470 {lab=vss}
N 20 470 70 470 {lab=vss}
N 210 430 240 430 {lab=vss}
N 210 430 210 470 {lab=vss}
N 210 470 240 470 {lab=vss}
N 240 470 240 490 {lab=vss}
N 240 460 240 470 {lab=vss}
N 410 370 410 400 {lab=vss}
N 380 340 410 340 {lab=vss}
N 380 340 380 380 {lab=vss}
N 380 380 410 380 {lab=vss}
N 20 220 50 220 {lab=vss}
N 210 220 240 220 {lab=vss}
N -180 -50 -180 -0 {lab=VDD}
N 20 -50 20 -0 {lab=VDD}
N 240 -50 240 -0 {lab=VDD}
N 410 -50 410 -0 {lab=VDD}
N -210 30 -180 30 {lab=VDD}
N -210 -20 -210 30 {lab=VDD}
N -210 -20 -180 -20 {lab=VDD}
N 20 30 50 30 {lab=VDD}
N 50 -20 50 30 {lab=VDD}
N 20 -20 50 -20 {lab=VDD}
N 210 30 240 30 {lab=VDD}
N 210 -20 210 30 {lab=VDD}
N 210 -20 240 -20 {lab=VDD}
N 410 30 440 30 {lab=VDD}
N 440 -20 440 30 {lab=VDD}
N 410 -20 440 -20 {lab=VDD}
N -220 -150 -190 -150 {lab=VDD}
N -190 -160 -190 -150 {lab=VDD}
N -100 -150 -80 -150 {lab=GND}
N 20 -150 40 -150 {lab=inp}
N 140 -150 160 -150 {lab=inn}
N 270 -150 300 -150 {lab=nb}
N 380 -150 410 -150 {lab=y}
N -80 -150 -70 -150 {lab=GND}
N -340 460 -330 460 {lab=vss}
N -330 420 -330 460 {lab=vss}
N -180 410 -180 430 {lab=vss}
N -190 430 -180 430 {lab=vss}
N 10 490 20 490 {lab=vss}
N 230 500 240 500 {lab=vss}
N 240 490 240 500 {lab=vss}
N 410 400 420 400 {lab=vss}
N 200 220 210 220 {lab=vss}
N 50 220 60 220 {lab=vss}
C {pmos4_p_cp8d.sym} 0 30 0 0 {name=M3
W=20u
L=8u
nf=1
mult=40
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.1e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.1e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.1e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.1e-6)')"
nrd="expr('1.8e-6 / @W ')" nrs="expr('1.8e-6 / @W ')"
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {nmos4_n_cp8d.sym} 0 220 0 0 {name=M1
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
C {pmos4_p_cp8d.sym} 260 30 0 1 {name=M3B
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
C {nmos4_n_cp8d.sym} 260 220 0 1 {name=M2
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
C {pmos4_p_cp8d.sym} -160 30 0 1 {name=M5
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
C {pmos4_p_cp8d.sym} 390 30 0 0 {name=M4B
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
C {res2_rnw_cp8d.sym} 130 340 3 0 {name=R3
W=10u
L=600u
model=RNW
mult=1
spiceprefix=X
}
C {nmos4_n_cp8d.sym} 0 430 0 0 {name=MT1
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
C {nmos4_n_cp8d.sym} 260 430 0 1 {name=MT2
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
C {pmos4_p_cp8d.sym} -330 340 3 1 {name=MCL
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
model=p
spiceprefix=M
}
C {nmos4_n_cp8d.sym} -160 350 0 1 {name=M6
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
C {nmos4_n_cp8d.sym} 430 340 0 1 {name=M4
W=10u
L=8u
nf=1 
mult=40
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.1e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.1e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.1e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.1e-6)')"
nrd="expr('1.8e-6 / @W ')" nrs="expr('1.8e-6 / @W ')"
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {lab_wire.sym} -180 220 0 0 {name=p1 sig_type=std_logic lab=y}
C {lab_wire.sym} -110 350 0 1 {name=p2 sig_type=std_logic lab=d3}
C {lab_wire.sym} -60 430 0 0 {name=p3 sig_type=std_logic lab=nb}
C {lab_wire.sym} 320 430 0 1 {name=p4 sig_type=std_logic lab=nb}
C {lab_wire.sym} -60 220 0 0 {name=p5 sig_type=std_logic lab=inp}
C {lab_wire.sym} 320 220 0 1 {name=p6 sig_type=std_logic lab=inn}
C {lab_wire.sym} 40 340 0 0 {name=p7 sig_type=std_logic lab=s1}
C {lab_wire.sym} 220 340 0 1 {name=p8 sig_type=std_logic lab=s2}
C {lab_wire.sym} 20 100 0 1 {name=p9 sig_type=std_logic lab=d1}
C {lab_wire.sym} 240 90 0 0 {name=p10 sig_type=std_logic lab=d2}
C {lab_wire.sym} 410 160 0 1 {name=p11 sig_type=std_logic lab=d3}
C {lab_wire.sym} 530 340 0 1 {name=p12 sig_type=std_logic lab=d3}
C {vdd.sym} -180 -50 0 0 {name=l8 lab=VDD}
C {vdd.sym} 20 -50 0 0 {name=l9 lab=VDD}
C {vdd.sym} 240 -50 0 0 {name=l10 lab=VDD}
C {vdd.sym} 410 -50 0 0 {name=l11 lab=VDD}
C {iopin.sym} -220 -150 0 1 {name=p13 lab=VDD}
C {iopin.sym} -100 -150 0 1 {name=p14 lab=VSS}
C {iopin.sym} 20 -150 0 1 {name=p15 lab=inp}
C {iopin.sym} 140 -150 0 1 {name=p16 lab=inn}
C {iopin.sym} 270 -150 0 1 {name=p17 lab=nb}
C {vdd.sym} -190 -160 0 0 {name=l12 lab=VDD}
C {lab_wire.sym} 40 -150 0 1 {name=p18 sig_type=std_logic lab=inp}
C {lab_wire.sym} 160 -150 0 1 {name=p19 sig_type=std_logic lab=inn}
C {lab_wire.sym} 300 -150 0 1 {name=p20 sig_type=std_logic lab=nb}
C {iopin.sym} 380 -150 0 1 {name=p21 lab=y}
C {lab_wire.sym} 410 -150 0 1 {name=p22 sig_type=std_logic lab=y}
C {lab_wire.sym} -70 -150 0 1 {name=p23 sig_type=std_logic lab=vss}
C {lab_wire.sym} -340 460 0 0 {name=p24 sig_type=std_logic lab=vss}
C {lab_wire.sym} -190 430 0 0 {name=p25 sig_type=std_logic lab=vss}
C {lab_wire.sym} 10 490 0 0 {name=p26 sig_type=std_logic lab=vss}
C {lab_wire.sym} 230 500 0 0 {name=p27 sig_type=std_logic lab=vss}
C {lab_wire.sym} 420 400 0 1 {name=p28 sig_type=std_logic lab=vss}
C {lab_wire.sym} 200 220 0 0 {name=p29 sig_type=std_logic lab=vss}
C {lab_wire.sym} 60 220 0 1 {name=p30 sig_type=std_logic lab=vss}
