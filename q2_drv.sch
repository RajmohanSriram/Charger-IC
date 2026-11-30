v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 60 40 90 {lab=0}
N -30 30 0 30 {lab=on}
N 40 -30 40 0 {lab=q2g}
N 40 -30 150 -30 {lab=q2g}
N -30 80 -20 80 {lab=VSS}
N -20 80 -20 90 {lab=VSS}
N 40 30 90 30 {lab=0}
N 90 30 90 70 {lab=0}
N 40 70 90 70 {lab=0}
C {nmos4_n_cp8d.sym} 20 30 0 0 {name=MQ2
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
C {gnd.sym} 40 90 0 0 {name=l1 lab=0}
C {iopin.sym} -30 30 0 1 {name=p1 lab=on}
C {iopin.sym} 150 -30 0 0 {name=p2 lab=q2g}
C {iopin.sym} -30 80 0 1 {name=p3 lab=VSS}
C {gnd.sym} -20 90 0 0 {name=l2 lab=0}
