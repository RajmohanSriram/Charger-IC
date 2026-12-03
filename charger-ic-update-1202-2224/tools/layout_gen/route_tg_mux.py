import klayout.db as db
ly=db.Layout(); ly.read("charger_blocks.gds"); t=ly.cell("tg_mux")
L={k:ly.layer(*v) for k,v in dict(m1=(8,0),m2=(10,0),via=(9,0),m1l=(8,7),m2l=(10,7)).items()}
def B(l,x1,y1,x2,y2): t.shapes(L[l]).insert(db.DBox(x1,y1,x2,y2))
def via(cx,cy):
    B("via",cx-.75,cy-.75,cx+.75,cy+.75); B("m1",cx-1.25,cy-1.25,cx+1.25,cy+1.25); B("m2",cx-1.25,cy-1.25,cx+1.25,cy+1.25)
def lab(l,txt,x,y): t.shapes(L[l]).insert(db.DText(txt,db.DTrans(x,y)))
# --- power
B("m1",3.4,-33.7,29.2,-31.7); B("m1",27.2,-33.7,29.2,-16.2); B("m1",27.2,-18.2,30.2,-16.2)   # VDD rail -> MI1 tap
B("m1",32.9,-16.2,34.9,-14.9)                                                             # MI1.S -> VDD
B("m1",1.1,-80.7,33,-78.7); B("m1",31,-80.7,33,-73.3)                                      # VSS rail -> MI2 tap
B("m1",33.4,-71.3,35.4,-70)                                                               # MI2.S -> VSS
lab("m1l","VDD",15,-32.7); lab("m1l","VSS",15,-79.7)
# --- top zone: M1 stubs up from PMOS pins to M2 tracks
TS,TN,TA,TB=2.75,6.75,10.75,14.75          # track centre y: sel, seln, a, b
B("m1",3.1,-4.3,5.1,TS); via(4.1,TS)       # MAP.G  -> sel
B("m1",29.9,-4.3,31.9,TS); via(30.9,TS)    # MI1.G  -> sel
B("m1",16.5,-4.3,18.5,TN); via(17.5,TN)    # MBP.G  -> seln
B("m1",36.9,-1,38.9,TN); via(37.9,TN)      # MI1.D  -> seln
B("m1",10.1,-1,12.1,TA); via(11.1,TA)      # MAP.D  -> a
B("m1",23.5,-1,25.5,TB); via(24.5,TB)      # MBP.D  -> b
B("m2",2.85,TS-1.25,46.5,TS+1.25); B("m2",16.25,TN-1.25,50.5,TN+1.25)
B("m2",-6,TA-1.25,12.35,TA+1.25); B("m2",23.25,TB-1.25,54.5,TB+1.25)
# --- side buses (M2 verticals)
CS,CN,CO_=-42.75,-47.75,-36.25             # channel track centre y: sel, seln, out
B("m2",44,CS-1.25,46.5,TS+1.25)            # sel
B("m2",48,CN-1.25,50.5,TN+1.25)            # seln
B("m2",52,-76.5,54.5,TB+1.25)              # b
B("m2",-6,-76.5,-3.5,TA+1.25)              # a
# --- channel: out (PMOS S bottoms via M2 down, NMOS D tops via M1 up)
via(6.85,-29.15); via(20.25,-29.15)          # MAP.S, MBP.S  (below contacts, above VDD rail)
B("m2",5.6,CO_-1.25,8.1,-27.9); B("m2",19.0,CO_-1.25,21.5,-27.9)
B("m1",7.8,-58,9.8,CO_); via(8.8,CO_)      # MAN.D -> out
B("m1",22.6,-58,24.6,CO_); via(23.6,CO_)   # MBN.D -> out
B("m2",5.6,CO_-1.25,24.85,CO_+1.25)
# channel: sel / seln to NMOS side
B("m1",15.6,-61.3,17.6,CS); via(16.6,CS)   # MBN.G -> sel
B("m1",30.4,-61.3,32.4,CS); via(31.4,CS)   # MI2.G -> sel
B("m2",15.35,CS-1.25,46.5,CS+1.25)
B("m1",0.8,-61.3,2.8,CN); via(1.8,CN)      # MAN.G -> seln
B("m1",37.8,-58,39.8,CN); via(38.8,CN)     # MI2.D -> seln
B("m2",0.55,CN-1.25,50.5,CN+1.25)
# --- bottom: NMOS S bottoms out to a / b buses
via(4.6,-75.25); B("m2",-6,-76.5,5.85,-74)       # MAN.S -> a
via(19.4,-75.25); B("m2",18.15,-76.5,54.5,-74)   # MBN.S -> b
for n,x,y in (("sel",40,TS),("a",0,TA),("b",40,TB),("out",15,CO_)):
    lab("m2l",n,x,y)
ly.write("tg_mux_routed.gds")
