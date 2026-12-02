v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 240 -40 330 -40 {lab=#net1}
N 240 -10 330 -10 {lab=#net2}
N 240 20 330 20 {lab=#net3}
N 240 50 330 50 {lab=#net4}
N 240 80 330 80 {lab=CMP_C10}
N 240 110 330 110 {lab=#net5}
N 240 140 330 140 {lab=#net6}
N 240 170 330 170 {lab=CHG_EN}
N 240 230 260 230 {lab=CHG_EN}
N 260 170 260 230 {lab=CHG_EN}
N 240 200 260 200 {lab=CHG_EN}
N 240 260 300 260 {lab=#net7}
N 300 200 300 260 {lab=#net7}
N 300 200 330 200 {lab=#net7}
N 870 -170 890 -170 {lab=CE_A}
N 870 -60 890 -60 {lab=CLK}
N 630 -40 650 -40 {lab=CE_A}
N 640 -10 650 -10 {lab=RST_N}
N 630 -10 640 -10 {lab=RST_N}
N 630 20 650 20 {lab=CLK}
N 870 50 880 50 {lab=RST_N}
N 880 50 890 50 {lab=RST_N}
N 630 50 650 50 {lab=CHRG_N}
N 630 80 650 80 {lab=STBY_N}
N 870 320 890 320 {lab=STBY_N}
N 870 210 890 210 {lab=CHRG_N}
N -320 -190 -290 -190 {lab=cs_n}
N -320 -90 -290 -90 {lab=cs_p}
N -320 30 -290 30 {lab=fb}
N -320 130 -290 130 {lab=temp}
N -320 230 -290 230 {lab=q2_g}
N -320 330 -290 330 {lab=q1_g}
N -90 -40 -60 -40 {lab=cs_n}
N -90 -10 -60 -10 {lab=cs_p}
N -90 20 -60 20 {lab=fb}
N -90 50 -60 50 {lab=temp}
N -90 80 -60 80 {lab=q2_g}
N -90 110 -60 110 {lab=q1_g}
N 860 460 890 460 {lab=CHG_EN}
N 860 570 890 570 {lab=CMP_C10}
N -320 470 -290 470 {lab=vref}
N -90 250 -60 250 {lab=vref}
N -320 580 -290 580 {lab=ycc}
N -90 290 -60 290 {lab=ycc}
N 90 -120 90 -90 {lab=VDD}
N 480 -120 480 -90 {lab=VDD}
N 80 370 80 390 {lab=0}
N 480 270 480 290 {lab=0}
N -680 -190 -620 -190 {lab=VDD}
N -680 -150 -620 -150 {lab=0}
N -680 -90 -620 -90 {lab=VDD}
N -680 -50 -620 -50 {lab=0}
N -680 30 -620 30 {lab=VDD}
N -680 70 -620 70 {lab=0}
N -680 130 -620 130 {lab=VDD}
N -680 170 -620 170 {lab=0}
N -680 230 -620 230 {lab=VDD}
N -680 270 -620 270 {lab=0}
N -680 330 -620 330 {lab=VDD}
N -680 370 -620 370 {lab=0}
N -320 450 -260 450 {lab=VDD}
N -320 490 -260 490 {lab=0}
N -320 560 -260 560 {lab=VDD}
N -320 600 -260 600 {lab=0}
N 1190 -170 1250 -170 {lab=VDD}
N 1190 -130 1250 -130 {lab=0}
N 1190 -60 1250 -60 {lab=VDD}
N 1190 -20 1250 -20 {lab=0}
N 1190 50 1250 50 {lab=VDD}
N 1190 90 1250 90 {lab=0}
N 830 190 890 190 {lab=VDD}
N 830 230 890 230 {lab=0}
N 830 300 890 300 {lab=VDD}
N 830 340 890 340 {lab=0}
N 830 440 890 440 {lab=VDD}
N 830 480 890 480 {lab=0}
N 830 550 890 550 {lab=VDD}
N 830 590 890 590 {lab=0}
N -220 -290 -160 -290 {lab=VDD}
N -220 -270 -160 -270 {lab=0}
N 270 -280 330 -280 {lab=VDD}
N 270 -260 330 -260 {lab=0}
N -160 530 -100 530 {lab=VDD}
N -160 550 -100 550 {lab=0}
N 290 540 350 540 {lab=VDD}
N 290 560 350 560 {lab=0}
N 1190 -150 1300 -150 {lab=CE_A}
N 1190 -40 1290 -40 {lab=CLK}
N 1190 70 1290 70 {lab=RST_N}
N 1190 190 1240 190 {lab=CHRG_N}
N 1190 300 1240 300 {lab=STBY_N}
C {charger_schematics/charger_afe.sym} -40 -70 0 0 {name=XAFE}
C {charger_schematics/charger_fsm.sym} 350 -70 0 0 {name=XFSM}
C {IPPD00.sym} 1040 -150 0 1 {name=x5}
C {IPPD00.sym} 1040 -40 0 1 {name=x2}
C {IPPD00.sym} 1040 70 0 1 {name=x1}
C {lab_wire.sym} 870 -170 0 0 {name=p1 sig_type=std_logic lab=CE_A}
C {lab_wire.sym} 870 -60 0 0 {name=p2 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 650 -40 0 1 {name=p4 sig_type=std_logic lab=CE_A}
C {lab_wire.sym} 650 -10 0 1 {name=p3 sig_type=std_logic lab=RST_N}
C {lab_wire.sym} 650 20 0 1 {name=p5 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 870 50 0 0 {name=p6 sig_type=std_logic lab=RST_N}
C {OTPD02.sym} 1040 210 0 0 {name=x8}
C {OTPD02.sym} 1040 320 0 0 {name=x3}
C {lab_wire.sym} 650 50 0 1 {name=p7 sig_type=std_logic lab=CHRG_N}
C {lab_wire.sym} 650 80 0 1 {name=p8 sig_type=std_logic lab=STBY_N}
C {lab_wire.sym} 870 320 0 0 {name=p9 sig_type=std_logic lab=STBY_N}
C {lab_wire.sym} 870 210 0 0 {name=p10 sig_type=std_logic lab=CHRG_N}
C {ASPAD00.sym} -470 470 0 1 {name=x4}
C {SPAD00.sym} -470 -170 0 0 {name=x6}
C {SPAD00.sym} -470 -70 0 0 {name=x7}
C {SPAD00.sym} -470 50 0 0 {name=x9}
C {SPAD00.sym} -470 150 0 0 {name=x10}
C {SPAD00.sym} -470 250 0 0 {name=x11}
C {SPAD00.sym} -470 350 0 0 {name=x12}
C {lab_wire.sym} -290 -190 0 1 {name=p11 sig_type=std_logic lab=cs_n}
C {lab_wire.sym} -290 -90 0 1 {name=p12 sig_type=std_logic lab=cs_p}
C {lab_wire.sym} -290 30 0 1 {name=p13 sig_type=std_logic lab=fb}
C {lab_wire.sym} -290 130 0 1 {name=p14 sig_type=std_logic lab=temp}
C {lab_wire.sym} -290 230 0 1 {name=p15 sig_type=std_logic lab=q2_g}
C {lab_wire.sym} -290 330 0 1 {name=p16 sig_type=std_logic lab=q1_g}
C {lab_wire.sym} -90 -40 0 0 {name=p17 sig_type=std_logic lab=cs_n}
C {lab_wire.sym} -90 -10 0 0 {name=p18 sig_type=std_logic lab=cs_p}
C {lab_wire.sym} -90 20 0 0 {name=p19 sig_type=std_logic lab=fb}
C {lab_wire.sym} -90 50 0 0 {name=p20 sig_type=std_logic lab=temp}
C {lab_wire.sym} -90 80 0 0 {name=p21 sig_type=std_logic lab=q2_g}
C {lab_wire.sym} -90 110 0 0 {name=p22 sig_type=std_logic lab=q1_g}
C {ASPAD00.sym} -470 590 0 1 {name=x13}
C {lab_wire.sym} 260 80 0 1 {name=p23 sig_type=std_logic lab=CMP_C10}
C {lab_wire.sym} 270 170 0 1 {name=p24 sig_type=std_logic lab=CHG_EN}
C {lab_wire.sym} 860 460 0 0 {name=p25 sig_type=std_logic lab=CHG_EN}
C {lab_wire.sym} 860 570 0 0 {name=p26 sig_type=std_logic lab=CMP_C10}
C {lab_wire.sym} -290 470 0 1 {name=p27 sig_type=std_logic lab=vref}
C {lab_wire.sym} -90 250 0 0 {name=p28 sig_type=std_logic lab=vref}
C {lab_wire.sym} -290 580 0 1 {name=p29 sig_type=std_logic lab=ycc}
C {lab_wire.sym} -90 290 0 0 {name=p30 sig_type=std_logic lab=ycc}
C {vdd.sym} 90 -120 0 0 {name=l1 lab=VDD}
C {vdd.sym} 480 -120 0 0 {name=l2 lab=VDD}
C {gnd.sym} 80 390 0 0 {name=l3 lab=0}
C {gnd.sym} 480 290 0 0 {name=l4 lab=0}
C {gnd.sym} -680 -150 0 0 {name=l5 lab=0}
C {vdd.sym} -680 -190 0 0 {name=l6 lab=VDD}
C {gnd.sym} -680 -50 0 0 {name=l7 lab=0}
C {vdd.sym} -680 -90 0 0 {name=l8 lab=VDD}
C {gnd.sym} -680 70 0 0 {name=l9 lab=0}
C {vdd.sym} -680 30 0 0 {name=l10 lab=VDD}
C {gnd.sym} -680 170 0 0 {name=l11 lab=0}
C {vdd.sym} -680 130 0 0 {name=l12 lab=VDD}
C {gnd.sym} -680 270 0 0 {name=l13 lab=0}
C {vdd.sym} -680 230 0 0 {name=l14 lab=VDD}
C {gnd.sym} -680 370 0 0 {name=l15 lab=0}
C {vdd.sym} -680 330 0 0 {name=l16 lab=VDD}
C {gnd.sym} -260 490 0 1 {name=l17 lab=0}
C {vdd.sym} -260 450 0 1 {name=l18 lab=VDD}
C {gnd.sym} -260 600 0 1 {name=l19 lab=0}
C {vdd.sym} -260 560 0 1 {name=l20 lab=VDD}
C {gnd.sym} 1250 -130 0 1 {name=l21 lab=0}
C {vdd.sym} 1250 -170 0 1 {name=l22 lab=VDD}
C {gnd.sym} 1250 -20 0 1 {name=l23 lab=0}
C {vdd.sym} 1250 -60 0 1 {name=l24 lab=VDD}
C {gnd.sym} 1250 90 0 1 {name=l25 lab=0}
C {vdd.sym} 1250 50 0 1 {name=l26 lab=VDD}
C {gnd.sym} 830 230 0 0 {name=l27 lab=0}
C {vdd.sym} 830 190 0 0 {name=l28 lab=VDD}
C {gnd.sym} 830 340 0 0 {name=l29 lab=0}
C {vdd.sym} 830 300 0 0 {name=l30 lab=VDD}
C {gnd.sym} 830 480 0 0 {name=l31 lab=0}
C {vdd.sym} 830 440 0 0 {name=l32 lab=VDD}
C {gnd.sym} 830 590 0 0 {name=l33 lab=0}
C {vdd.sym} 830 550 0 0 {name=l34 lab=VDD}
C {PVDD01.sym} 50 540 0 0 {name=x16}
C {PVSS01.sym} 500 550 0 0 {name=x17}
C {PVDD01.sym} -10 -280 0 0 {name=x18}
C {PVSS01.sym} 480 -270 0 0 {name=x19}
C {gnd.sym} -220 -270 0 0 {name=l35 lab=0}
C {vdd.sym} -220 -290 0 0 {name=l36 lab=VDD}
C {gnd.sym} 270 -260 0 0 {name=l37 lab=0}
C {vdd.sym} 270 -280 0 0 {name=l38 lab=VDD}
C {gnd.sym} -160 550 0 0 {name=l39 lab=0}
C {vdd.sym} -160 530 0 0 {name=l40 lab=VDD}
C {gnd.sym} 290 560 0 0 {name=l41 lab=0}
C {vdd.sym} 290 540 0 0 {name=l42 lab=VDD}
C {iopin.sym} 1300 -150 0 0 {name=p31 lab=CE_A}
C {iopin.sym} 1290 -40 0 0 {name=p32 lab=CLK}
C {iopin.sym} 1290 70 0 0 {name=p33 lab=RST_N}
C {iopin.sym} 1240 190 0 0 {name=p34 lab=CHRG_N}
C {iopin.sym} 1240 300 0 0 {name=p35 lab=STBY_N}
C {iopin.sym} 1260 440 0 0 {name=p36 lab=CHG_EN}
C {OTPD02.sym} 1060 460 0 0 {name=x14}
