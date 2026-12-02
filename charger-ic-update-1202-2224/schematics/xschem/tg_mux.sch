v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -10 -40 10 -40 {lab=sel}
N -10 -40 -10 120 {lab=sel}
N -10 120 10 120 {lab=sel}
N 50 -10 50 90 {lab=seln}
N 50 150 50 190 {lab=vss}
N 50 -100 50 -70 {lab=VDD}
N 600 110 670 110 {lab=sel}
N 280 110 320 110 {lab=seln}
N 950 110 990 110 {lab=seln}
N 360 60 360 80 {lab=a}
N 360 60 560 60 {lab=a}
N 560 60 560 80 {lab=a}
N 360 140 360 160 {lab=out}
N 360 160 560 160 {lab=out}
N 560 140 560 160 {lab=out}
N 710 140 710 160 {lab=out}
N 560 160 710 160 {lab=out}
N 710 160 910 160 {lab=out}
N 910 140 910 160 {lab=out}
N 710 60 710 80 {lab=b}
N 710 60 910 60 {lab=b}
N 910 60 910 80 {lab=b}
N 50 40 110 40 {lab=seln}
N -70 40 -10 40 {lab=sel}
N 50 -40 80 -40 {lab=VDD}
N 80 -90 80 -40 {lab=VDD}
N 50 -90 80 -90 {lab=VDD}
N 50 120 110 120 {lab=vss}
N 110 120 110 180 {lab=vss}
N 50 180 110 180 {lab=vss}
N 360 110 390 110 {lab=vss}
N 710 110 750 110 {lab=vss}
N 490 110 560 110 {lab=VDD}
N 840 110 910 110 {lab=VDD}
N 460 20 460 60 {lab=a}
N 430 20 460 20 {lab=a}
N 810 20 810 60 {lab=b}
N 770 20 810 20 {lab=b}
N 640 160 640 210 {lab=out}
N 640 210 690 210 {lab=out}
N 290 -80 310 -80 {lab=VDD}
N 310 -90 310 -80 {lab=VDD}
N 400 -80 420 -80 {lab=VSS}
N 510 -80 540 -80 {lab=sel}
N 640 -80 660 -80 {lab=a}
N 740 -80 760 -80 {lab=b}
N 850 -80 870 -80 {lab=out}
N 420 -80 430 -80 {lab=VSS}
N 40 190 50 190 {lab=vss}
N 750 110 760 110 {lab=vss}
N 390 110 400 110 {lab=vss}
C {pmos4_p_cp8d.sym} 30 -40 0 0 {name=MI1
W=4.5u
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
C {nmos4_n_cp8d.sym} 30 120 0 0 {name=MI2
W=2.5u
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
C {vdd.sym} 50 -100 0 0 {name=l1 lab=VDD}
C {nmos4_n_cp8d.sym} 340 110 0 0 {name=MAN
W=10u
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
C {pmos4_p_cp8d.sym} 580 110 0 1 {name=MAP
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
model=p
spiceprefix=M
}
C {nmos4_n_cp8d.sym} 690 110 0 0 {name=MBN
W=10u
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
C {pmos4_p_cp8d.sym} 930 110 0 1 {name=MBP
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
model=p
spiceprefix=M
}
C {lab_wire.sym} 280 110 0 0 {name=p1 sig_type=std_logic lab=seln}
C {lab_wire.sym} 110 40 0 1 {name=p2 sig_type=std_logic lab=seln}
C {lab_wire.sym} 990 110 0 1 {name=p3 sig_type=std_logic lab=seln}
C {lab_wire.sym} -70 40 0 0 {name=p4 sig_type=std_logic lab=sel}
C {lab_wire.sym} 640 110 0 0 {name=p5 sig_type=std_logic lab=sel}
C {vdd.sym} 490 110 0 0 {name=l5 lab=VDD}
C {vdd.sym} 840 110 0 0 {name=l6 lab=VDD}
C {lab_wire.sym} 430 20 0 0 {name=p6 sig_type=std_logic lab=a}
C {lab_wire.sym} 770 20 0 0 {name=p7 sig_type=std_logic lab=b}
C {lab_wire.sym} 690 210 0 1 {name=p8 sig_type=std_logic lab=out}
C {iopin.sym} 290 -80 0 1 {name=p9 lab=VDD}
C {vdd.sym} 310 -90 0 0 {name=l7 lab=VDD}
C {iopin.sym} 400 -80 0 1 {name=p10 lab=VSS}
C {iopin.sym} 510 -80 0 1 {name=p11 lab=sel}
C {lab_wire.sym} 540 -80 0 1 {name=p12 sig_type=std_logic lab=sel}
C {iopin.sym} 640 -80 0 1 {name=p13 lab=a}
C {lab_wire.sym} 660 -80 0 1 {name=p14 sig_type=std_logic lab=a}
C {iopin.sym} 740 -80 0 1 {name=p15 lab=b}
C {lab_wire.sym} 760 -80 0 1 {name=p16 sig_type=std_logic lab=b}
C {iopin.sym} 850 -80 0 1 {name=p17 lab=out}
C {lab_wire.sym} 870 -80 0 1 {name=p18 sig_type=std_logic lab=out}
C {lab_wire.sym} 430 -80 0 1 {name=p19 sig_type=std_logic lab=vss}
C {lab_wire.sym} 40 190 0 0 {name=p20 sig_type=std_logic lab=vss}
C {lab_wire.sym} 760 110 0 1 {name=p21 sig_type=std_logic lab=vss}
C {lab_wire.sym} 400 110 0 1 {name=p22 sig_type=std_logic lab=vss}
