import sys,time
from check import *
which=sys.argv[1]
T={'cn5':((0,0,0,-25,0),800,[(-4,6)],{2:9,5:5}),
   '389a1':((0,1,1,-2,0),389,[(-1,1),(0,0)],{389:2}),
   '5077a1':((0,0,1,-7,6),5077,[(-2,3),(-1,3),(0,2)],{5077:0}),
   '91b1':((0,1,1,-7,5),91,[(-1,3)],{7:3,13:3}),
   }
a,N,g,ks=T[which]; g=[(Fr(x),Fr(y)) for x,y in g]; t0=time.time()
assert all(curve_eq(a,*P)==0 for P in g); r=len(g)
def tick(s): print(f'   [{time.time()-t0:.1f}s] {s}',flush=True)
A=an_list(a,int(6*N**.5)+20); y=mp.mpf('1.1'); tick(f'disc={binv(a)[6]} fe sign={mp.nstr(theta(A,N,y)*y**2/theta(A,N,1/y),8)}')
low=[lead(A,N,j) for j in range(r%2,r,2)]; L=lead(A,N,r); tick(f'lower derivs {[mp.nstr(x,3) for x in low]} L*={mp.nstr(L,10)}')
Om,comp=period(a); tick(f'Om={mp.nstr(Om,12)} comps={comp}')
R=regulator(a,g); tick(f'J3={mp.nstr(R,9)}'); t=torsion(a); tick(f'tors={t}')
c=Fr(1)
for p,k in ks.items():
    if k==0: assert binv(a)[6]%(p*p); tick(f'c_{p}=1 (ord_p D = 1)'); continue
    o=tamagawa(a,p,k); tick(f'c_{p}: {[str(x) for x in o]}'); c*=o[-1]
print(which,'rank',r,'Sha predicted by P =',mp.nstr(L*t*t/(Om*R*c.numerator)*c.denominator,9))
