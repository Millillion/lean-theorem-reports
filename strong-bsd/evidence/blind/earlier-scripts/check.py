# Literal numerical test of the file's definitions, over Q.
import itertools, sys
from fractions import Fraction as Fr
from math import gcd
import mpmath as mp
mp.mp.dps = 30

def binv(a):
    a1,a2,a3,a4,a6=a
    b2=a1*a1+4*a2; b4=2*a4+a1*a3; b6=a3*a3+4*a6
    b8=a1*a1*a6+4*a2*a6-a1*a3*a4+a2*a3*a3-a4*a4
    c4=b2*b2-24*b4; D=-b2*b2*b8-8*b4**3-27*b6*b6+9*b2*b4*b6
    c6=-b2**3+36*b2*b4-216*b6
    return b2,b4,b6,b8,c4,c6,D
def curve_eq(a,x,y): 
    a1,a2,a3,a4,a6=a; return y*y+a1*x*y+a3*y-(x**3+a2*x*x+a4*x+a6)
def nonsing_affine(a,p):
    a1,a2,a3,a4,a6=a; r=[]; sing=[]
    for x in range(p):
        for y in range(p):
            if curve_eq(a,x,y)%p==0:
                if (a1*y-3*x*x-2*a2*x-a4)%p or (2*y+a1*x+a3)%p: r.append((x,y))
                else: sing.append((x,y))
    return r,sing
def count_affine_fast(a,p):       # number of affine solutions (good red.)
    if p==2: return len(nonsing_affine(a,p)[0])
    b2,b4,b6=binv(a)[:3]; t=0
    for x in range(p):
        f=(4*x**3+b2*x*x+2*b4*x+b6)%p
        t+= 1 if f==0 else (2 if pow(f,(p-1)//2,p)==1 else 0)
    return t
def splits_test(a,p):             # A3's polynomial has a root mod p (degree 2, so = Splits)
    b2,b4,b6,b8,c4,c6,D=binv(a)
    return any((c4*X*X+a[0]*c4*X-(54*b6-3*b2*b4+a[1]*c4))%p==0 for X in range(p))
def local_poly(a,p):              # B : returns (e1,e2) for 1+e1 X+e2 X^2
    b2,b4,b6,b8,c4,c6,D=binv(a)
    if D%p: 
        ap=p+1-(count_affine_fast(a,p)+1); return (-ap,p)
    if c4%p: return (-1,0) if splits_test(a,p) else (1,0)
    return (0,0)
# ---- exhaustive test of the splitting polynomial against #E_ns
def split_exhaustive():
    n=0
    for p in (2,3,5,7):
        for a in itertools.product(range(p),repeat=5):
            b=binv(a)
            if b[6]%p==0 and b[4]%p:
                ns=len(nonsing_affine(a,p)[0])+1
                assert ns==(p-1 if splits_test(a,p) else p+1),(p,a,ns); n+=1
    return n
def primes(n):
    s=bytearray([1])*(n+1); s[:2]=b'\0\0'
    for i in range(2,int(n**.5)+1):
        if s[i]: s[i*i::i]=bytearray(len(s[i*i::i]))
    return [i for i in range(n+1) if s[i]]
def an_list(a,M):                 # D : Euler product of 1/B(p^-s)
    A=[0]*(M+1); A[1]=1
    for p in primes(M):
        e1,e2=local_poly(a,p); pw=[1]; q=p
        while q<=M:
            k=len(pw); pw.append(-e1*pw[k-1]-(e2*pw[k-2] if k>1 else 0)); q*=p
        B=A[:]
        for m in range(1,M+1):
            if A[m]:
                q=p;k=1
                while m*q<=M: B[m*q]+=A[m]*pw[k]; q*=p;k+=1
        A=B
    return A
def G(r,x):
    if r==0: return mp.exp(-x)
    if r==1: return mp.e1(x)
    return mp.quad(lambda t: mp.exp(-x*mp.exp(t))*t**(r-1),[0,1,2,3,5,8])/mp.factorial(r-1)
def lead(A,N,r):                  # L^(r)(1)/r! given lower same-parity derivatives vanish
    sN=mp.sqrt(N); s=mp.mpf(0)
    for n in range(1,len(A)):
        x=2*mp.pi*n/sN
        if x>45: break
        if A[n]: s+=mp.mpf(A[n])/n*G(r,x)
    return 2*s
def theta(A,N,y): return mp.fsum(A[n]*mp.exp(-2*mp.pi*n*y/mp.sqrt(N)) for n in range(1,len(A)) if A[n])
def period(a):                    # H1 = 2 * int (sqrt f)^-1  with junk 0 where f<=0
    b2,b4,b6=[mp.mpf(Fr(t).numerator)/Fr(t).denominator for t in binv(a)[:3]]
    rts=mp.polyroots([4,b2,2*b4,b6],maxsteps=500,extraprec=200)
    re=sorted([mp.re(z) for z in rts if abs(mp.im(z))<mp.mpf(10)**-15])
    def tail(e): # x=e+t^2 ; f=4 t^2 q(x)
        oth=[z for z in rts]; oth.remove(min(oth,key=lambda z:abs(z-e)))
        g=lambda t: 1/mp.sqrt(mp.re((e+t*t-oth[0])*(e+t*t-oth[1])))
        w=max(1,max(abs(o-e) for o in oth))**mp.mpf('.5')
        return mp.quad(g,[0,w/4,w/2,w,2*w,8*w,mp.inf])
    if len(re)==1: return 2*tail(re[0]),1
    e3,e2,e1=re
    egg=mp.quad(lambda th: 1/mp.sqrt(e1-(e3+(e2-e3)*mp.sin(th)**2)),[0,mp.pi/4,mp.pi/2])
    return 2*(tail(e1)+egg),2
# group law on exact rationals
def add(a,P,Q):
    a1,a2,a3,a4,a6=a
    if P is None: return Q
    if Q is None: return P
    x1,y1=P;x2,y2=Q
    if x1==x2:
        if y1+y2+a1*x2+a3==0: return None
        l=Fr(3*x1*x1+2*a2*x1+a4-a1*y1)/(2*y1+a1*x1+a3)
    else: l=Fr(y2-y1)/(x2-x1)
    x3=l*l+a1*l-a2-x1-x2; return (x3,-(l*(x3-x1)+y1)-a1*x3-a3)
def lnint(n):
    n=abs(n); b=n.bit_length()
    return mp.log(n) if b<200 else mp.log(n>>(b-150))+(b-150)*mp.log(2)
def J1(a,P,nmax=7):               # lim h(2^n P)/4^n ; x-only doubling, exact
    b2,b4,b6,b8=binv(a)[:4]
    if P is None: return mp.mpf(0)
    m=1
    for t in (b2,b4,b6,b8): m=m*Fr(t).denominator//gcd(m,Fr(t).denominator)
    B2,B4,B6,B8=[int(m*Fr(t)) for t in (b2,b4,b6,b8)]
    X,Z=Fr(P[0]).numerator,Fr(P[0]).denominator; v=[]
    for n in range(nmax+1):
        v.append(lnint(max(abs(X),abs(Z)))/mp.mpf(4)**n)
        X,Z=(m*X**4-B4*X*X*Z*Z-2*B6*X*Z**3-B8*Z**4, 4*m*X**3*Z+B2*X*X*Z*Z+2*B4*X*Z**3+B6*Z**4)
        if Z==0: return mp.mpf(0)
        g=gcd(X,Z); X//=g; Z//=g
    return v[-1]
def regulator(a,gens):            # J3
    r=len(gens)
    if r==0: return mp.mpf(1)
    h=[J1(a,P) for P in gens]; M=mp.matrix(r,r)
    for i in range(r):
        for j in range(r): M[i,j]=(J1(a,add(a,gens[i],gens[j]))-h[i]-h[j])/2
    return abs(mp.det(M))
def torsion(a):                   # brute force: integral multiples; search small-height points of finite order
    b2,b4,b6=binv(a)[:3]; pts=1
    from math import isqrt
    for d in (1,2):               # x = X/d^2 (denominator only 4 possible)
        for X in range(-3000,3001):
            if d>1 and X%2==0: continue
            x=Fr(X,d*d); f=4*x**3+b2*x*x+2*b4*x+b6
            if f<0: continue
            n,de=f.numerator,f.denominator
            if isqrt(n)**2!=n or isqrt(de)**2!=de: continue
            s=Fr(isqrt(n),isqrt(de))
            for sg in ({s,-s}):
                y=(sg-a[0]*x-a[2])/2; Q=(x,y); R=Q;k=1
                while R is not None and k<=12: R=add(a,R,Q);k+=1
                if R is None: pts+=1
    return pts
def tamagawa(a,p,kmax):           # M2 literally as an index, by Haar measure: c=(p*N_k/p^k+1)/#E_ns(F_p)
    ns,sg=nonsing_affine(a,p); (x0,y0),=sg; b2,b4,b6=binv(a)[:3]; out=[]
    for k in range(2,kmax+1):
        q=p**k; S=0
        if p==2:
            for x in range(x0,q,p):
                for y in range(y0,q,p):
                    if curve_eq(a,x,y)%q==0: S+=1
        else:
            for x in range(x0,q,p):
                d=(4*x**3+b2*x*x+2*b4*x+b6)%q
                if d==0: S+=p**(k//2)
                else:
                    v=0
                    while d%p==0: d//=p; v+=1
                    if v%2==0 and pow(d,(p-1)//2,p)==1: S+=2*p**(v//2)
        out.append(Fr(p*(len(ns)*p**(k-1)+S)+q,q)/(len(ns)+1))
    return out
if __name__=='__main__':
    print('split polynomial vs #E_ns, exhaustive cases ok:',split_exhaustive())
    T=[ # name, minimal model, N, gens, known Sha, kmax per p
     ('11a1',(0,-1,1,-10,-20),11,[],1),('11a3',(0,-1,1,0,0),11,[],1),
     ('14a1',(1,0,1,4,-6),14,[],1),('15a1',(1,1,1,-10,-10),15,[],1),
     ('27a3',(0,0,1,0,0),27,[],1),('32a2',(0,0,0,-1,0),32,[],1),
     ('571a1',(0,-1,1,-929,-10595),571,[],4),('681b1',(1,1,0,-1154,-15345),681,[],9),
     ('37a1',(0,0,1,-1,0),37,[(0,0)],1),('43a1',(0,1,1,0,0),43,[(0,0)],1),
     ('57a1',(0,-1,1,-2,2),57,[(2,1)],1),('65a1',(1,0,0,-1,0),65,[(1,0)],1),
     ('800:x3-25x',(0,0,0,-25,0),800,[(-4,6)],1),
     ('389a1',(0,1,1,-2,0),389,[(-1,1),(0,0)],1),
     ('5077a1',(0,0,1,-7,6),5077,[(-2,3),(-1,3),(0,2)],1)]
    KM={2:8,3:10,5:7,7:6,11:5,13:4,19:4,37:3,43:3,227:2,389:2,571:2,5077:2}
    for name,a,N,g,sha in T:
        g=[(Fr(x),Fr(y)) for x,y in g]; assert all(curve_eq(a,*P)==0 for P in g)
        b=binv(a); D=b[6]
        bad=[p for p in primes(6000) if D%p==0]
        for p in bad: assert not(b[4]%p**4==0 and D%p**12==0)   # minimal
        A=an_list(a,int(8*N**.5)+30); r=len(g)
        w=(-1)**r; fe=theta(A,N,mp.mpf('1.1'))*mp.mpf('1.1')**2/theta(A,N,1/mp.mpf('1.1'))
        low=[lead(A,N,j) for j in range(r%2,r,2)]
        L=lead(A,N,r); Om,comp=period(a); R=regulator(a,g); t=torsion(a)
        c=1; cs=[]
        for p in bad:
            if p>600: 
                o=[Fr(1)] if D%(p*p) else None
            else: o=tamagawa(a,p,KM.get(p,2))
            cs.append((p,str(o[-1]),'stable' if len(o)<2 or o[-1]==o[-2] else 'NOT STABLE')); c*=o[-1]
        rest=Om*R*c.numerator/c.denominator/t**2
        print(f"{name} rank {r} comps {comp} w={mp.nstr(fe,8)} lower={[mp.nstr(x,3) for x in low]} L*={mp.nstr(L,12)} "
              f"Om={mp.nstr(Om,12)} Reg={mp.nstr(R,9)} c={cs} tors={t}  => L*/(Om Reg c/T^2)={mp.nstr(L/rest,9)}  known Sha={sha}",flush=True)
    # other models of the same curve: H3 = (|D|/|Dmin|)^(1/12)*H1 must not change, nor J3
    print('model independence:')
    for name,a,g in [('37a1',(0,0,1,-1,0),[(0,0)]),('389a1',(0,1,1,-2,0),[(-1,1),(0,0)])]:
        Dm=abs(binv(a)[6]); print(name,'minimal: H3=',mp.nstr(period(a)[0],12),'J3=',mp.nstr(regulator(a,[(Fr(x),Fr(y)) for x,y in g]),8))
        for u,rr,s,tt in [(Fr(1,2),0,0,0),(Fr(3),1,0,2),(Fr(-2,5),Fr(1,3),1,Fr(1,2))]:
            a1,a2,a3,a4,a6=map(Fr,a); i=1/u
            a_=(i*(a1+2*s),i**2*(a2-s*a1+3*rr-s*s),i**3*(a3+rr*a1+2*tt),i**4*(a4-s*a3+2*rr*a2-(tt+rr*s)*a1+3*rr*rr-2*s*tt),i**6*(a6+rr*a4+rr*rr*a2+rr**3-tt*a3-tt*tt-rr*tt*a1))
            D=abs(binv(a_)[6]); ratio=Fr(D)/Dm
            H3=(mp.mpf(ratio.numerator)/ratio.denominator)**(mp.mpf(1)/12)*period(a_)[0]
            gg=[((Fr(x)-rr)*i**2,(Fr(y)-s*(Fr(x)-rr)-tt)*i**3) for x,y in g]
            assert all(curve_eq(a_,*P)==0 for P in gg)
            print('  u=',u,'|D|/|Dmin|=',ratio,'H1=',mp.nstr(period(a_)[0],10),'H3=',mp.nstr(H3,12),'J3=',mp.nstr(regulator(a_,gg),8))
