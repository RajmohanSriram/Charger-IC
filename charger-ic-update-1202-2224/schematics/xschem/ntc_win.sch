v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 150 260 150 330 {lab=nh}
N 150 120 150 200 {lab=vth_hot}
N 150 300 270 300 {lab=nh}
N 270 300 270 330 {lab=nh}
N 540 120 540 200 {lab=vth_cold}
N 540 260 540 330 {lab=nc}
N 540 300 770 300 {lab=nc}
N 770 300 770 330 {lab=nc}
N 270 390 270 410 {lab=vss}
N 150 390 150 410 {lab=vss}
N 540 390 540 410 {lab=vss}
N 770 390 770 410 {lab=vss}
N 760 360 770 360 {lab=vss}
N 760 360 760 400 {lab=vss}
N 760 400 770 400 {lab=vss}
N 260 360 270 360 {lab=vss}
N 260 360 260 400 {lab=vss}
N 260 400 270 400 {lab=vss}
N 310 360 350 360 {lab=temp_hot}
N 810 360 860 360 {lab=o2c}
N 150 30 150 60 {lab=VDD}
N 540 30 540 60 {lab=VDD}
N 1000 20 1050 20 {lab=vth_hot}
N 1000 290 1050 290 {lab=temp}
N 1000 430 1050 430 {lab=vth_cold}
N 150 160 210 160 {lab=vth_hot}
N 540 160 610 160 {lab=vth_cold}
N 1300 380 1330 380 {lab=o2c}
N 1300 330 1330 330 {lab=temp_cold}
N 1260 60 1290 60 {lab=temp_hot}
N 1000 100 1050 100 {lab=temp}
N 1120 470 1120 500 {lab=pb}
N 1140 130 1140 140 {lab=nb}
N 1140 140 1190 140 {lab=nb}
N 1120 130 1120 150 {lab=vss}
N 1200 470 1200 490 {lab=vss}
N 1120 -40 1120 -10 {lab=VDD}
N 1160 240 1160 260 {lab=VDD}
N 50 -90 80 -90 {lab=vdd}
N 80 -100 80 -90 {lab=vdd}
N 160 -90 190 -90 {lab=gnd}
N 280 -90 310 -90 {lab=nb}
N 410 -90 440 -90 {lab=pb}
N 530 -90 560 -90 {lab=temp}
N 720 -90 760 -90 {lab=temp_cold}
N 950 -70 980 -70 {lab=temp_hot}
N 980 -80 980 -70 {lab=temp_hot}
N 190 -90 200 -90 {lab=gnd}
N 140 420 150 420 {lab=vss}
N 150 410 150 420 {lab=vss}
N 270 420 280 420 {lab=vss}
N 270 410 270 420 {lab=vss}
N 530 410 540 410 {lab=vss}
N 760 420 770 420 {lab=vss}
N 770 410 770 420 {lab=vss}
N 1200 490 1210 490 {lab=vss}
N 1110 150 1120 150 {lab=vss}
C {res2_rpp_cp8d.sym} 150 90 0 0 {name=XRHT
W=2u
L=6335u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 150 230 0 0 {name=XRHB
W=2u
L=7595u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 150 360 0 1 {name=XRHD
W=2u
L=310u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 540 90 0 0 {name=XRCT
W=2u
L=11780u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 540 230 0 0 {name=XRCB
W=2u
L=2480u
model=RPP
mult=1
spiceprefix=X
}
C {res2_rpp_cp8d.sym} 540 360 0 0 {name=XRCD
W=2u
L=155u
model=RPP
mult=1
spiceprefix=X
}
C {nmos4_n_cp8d.sym} 290 360 0 1 {name=MH
W=20u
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
C {nmos4_n_cp8d.sym} 790 360 0 1 {name=MC
W=20u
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
C {vdd.sym} 150 30 0 0 {name=l5 lab=VDD}
C {vdd.sym} 540 30 0 0 {name=l6 lab=VDD}
C {charger_schematics/cmp_n.sym} 1050 -10 0 0 {name=x1}
C {charger_schematics/cmp_p.sym} 1070 250 0 0 {name=x2}
C {lab_wire.sym} 1000 290 0 0 {name=p2 sig_type=std_logic lab=temp}
C {lab_wire.sym} 210 160 0 1 {name=p3 sig_type=std_logic lab=vth_hot}
C {lab_wire.sym} 610 160 0 1 {name=p4 sig_type=std_logic lab=vth_cold}
C {lab_wire.sym} 190 300 0 1 {name=p5 sig_type=std_logic lab=nh}
C {lab_wire.sym} 350 360 0 1 {name=p6 sig_type=std_logic lab=temp_hot}
C {lab_wire.sym} 610 300 0 1 {name=p7 sig_type=std_logic lab=nc}
C {lab_wire.sym} 860 360 0 1 {name=p8 sig_type=std_logic lab=o2c}
C {lab_wire.sym} 1330 380 0 1 {name=p9 sig_type=std_logic lab=o2c}
C {lab_wire.sym} 1330 330 0 1 {name=p10 sig_type=std_logic lab=temp_cold}
C {lab_wire.sym} 1290 60 0 1 {name=p11 sig_type=std_logic lab=temp_hot}
C {lab_wire.sym} 1000 430 0 0 {name=p12 sig_type=std_logic lab=vth_cold}
C {lab_wire.sym} 1120 500 0 1 {name=p14 sig_type=std_logic lab=pb}
C {lab_wire.sym} 1190 140 0 1 {name=p15 sig_type=std_logic lab=nb}
C {vdd.sym} 1120 -40 0 0 {name=l9 lab=VDD}
C {vdd.sym} 1160 240 0 0 {name=l10 lab=VDD}
C {iopin.sym} 50 -90 0 1 {name=p16 lab=vdd}
C {iopin.sym} 160 -90 0 1 {name=p17 lab=VSS}
C {vdd.sym} 80 -100 0 0 {name=l11 lab=VDD}
C {iopin.sym} 280 -90 0 1 {name=p18 lab=nb}
C {lab_wire.sym} 310 -90 0 1 {name=p19 sig_type=std_logic lab=nb}
C {iopin.sym} 410 -90 0 1 {name=p20 lab=pb}
C {lab_wire.sym} 440 -90 0 1 {name=p21 sig_type=std_logic lab=pb}
C {iopin.sym} 530 -90 0 1 {name=p22 lab=temp}
C {lab_wire.sym} 560 -90 0 1 {name=p23 sig_type=std_logic lab=temp}
C {lab_wire.sym} 760 -90 0 1 {name=p24 sig_type=std_logic lab=temp_cold}
C {iopin.sym} 720 -90 0 1 {name=p25 lab=temp_cold}
C {lab_wire.sym} 980 -80 0 1 {name=p26 sig_type=std_logic lab=temp_hot}
C {iopin.sym} 950 -70 0 1 {name=p27 lab=temp_hot}
C {lab_wire.sym} 1000 100 0 0 {name=p1 sig_type=std_logic lab=temp}
C {lab_wire.sym} 1000 20 0 0 {name=p13 sig_type=std_logic lab=vth_hot}
C {lab_wire.sym} 200 -90 0 1 {name=p28 sig_type=std_logic lab=vss}
C {lab_wire.sym} 140 420 0 0 {name=p29 sig_type=std_logic lab=vss}
C {lab_wire.sym} 280 420 0 1 {name=p30 sig_type=std_logic lab=vss}
C {lab_wire.sym} 530 410 0 0 {name=p31 sig_type=std_logic lab=vss}
C {lab_wire.sym} 760 420 0 0 {name=p32 sig_type=std_logic lab=vss}
C {lab_wire.sym} 1210 490 0 1 {name=p33 sig_type=std_logic lab=vss}
C {lab_wire.sym} 1110 150 0 0 {name=p34 sig_type=std_logic lab=vss}
