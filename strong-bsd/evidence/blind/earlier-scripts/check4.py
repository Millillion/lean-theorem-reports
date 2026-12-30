from check import *
print('split polynomial vs #E_ns, exhaustive multiplicative cases checked:',split_exhaustive())
for name,a,g in [('37a1',(0,0,1,-1,0),[(0,0)]),('389a1',(0,1,1,-2,0),[(-1,1),(0,0)])]:
    Dm=abs(binv(a)[6]); print(name,'minimal: H3=',mp.nstr(period(a)[0],12),'J3=',mp.nstr(regulator(a,[(Fr(x),Fr(y)) for x,y in g]),7),flush=True)
    for u,rr,s,tt in [(Fr(1,2),0,0,0),(Fr(3),1,0,2),(Fr(-2,5),Fr(1,3),1,Fr(1,2))]:
        a1,a2,a3,a4,a6=map(Fr,a); i=1/u
        a_=(i*(a1+2*s),i**2*(a2-s*a1+3*rr-s*s),i**3*(a3+rr*a1+2*tt),i**4*(a4-s*a3+2*rr*a2-(tt+rr*s)*a1+3*rr*rr-2*s*tt),i**6*(a6+rr*a4+rr*rr*a2+rr**3-tt*a3-tt*tt-rr*tt*a1))
        ratio=Fr(abs(binv(a_)[6]))/Dm; H1=period(a_)[0]
        H3=(mp.mpf(ratio.numerator)/ratio.denominator)**(mp.mpf(1)/12)*H1
        gg=[((Fr(x)-rr)*i**2,(Fr(y)-s*(Fr(x)-rr)-tt)*i**3) for x,y in g]
        assert all(curve_eq(a_,*P)==0 for P in gg)
        print('  u=',u,'|D|/|Dmin|=',ratio,'H1=',mp.nstr(H1,10),'H3=',mp.nstr(H3,12),'J3=',mp.nstr(regulator(a_,gg),7) if name=='37a1' else '-',flush=True)
# literal F(s)=sum D(n)/n^s at s=3 against Mellin/AFE value using the functional equation, 37a1
a=(0,0,1,-1,0);N=37;A=an_list(a,6000);s=3
lit=mp.fsum(mp.mpf(A[n])/n**s for n in range(1,6001) if A[n])
X=2*mp.pi/mp.sqrt(N)
Lam=mp.fsum(A[n]*((X*n)**(-s)*mp.gammainc(s,X*n)-(X*n)**(-(2-s))*mp.gammainc(2-s,X*n)) for n in range(1,120) if A[n])
print('37a1: F(3) direct sum',mp.nstr(lit,9),' analytic continuation formula',mp.nstr(Lam*X**s/mp.gamma(s),9))
