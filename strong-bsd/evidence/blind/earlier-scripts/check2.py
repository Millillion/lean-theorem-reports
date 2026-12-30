from check import *
for name,a,ks,L,Om,t in [('11a1',(0,-1,1,-10,-20),{11:7},'0.253841860856','1.26920930428',5),
                    ('681b1',(1,1,0,-1154,-15345),{3:13,227:4},'1.84481520613','0.81991786939',4)]:
    c=Fr(1)
    for p,k in ks.items():
        if p==227: o=[]
        o=tamagawa(a,p,k if p!=227 else 3); print(name,p,'ord_p(D)=',next(i for i in range(99) if binv(a)[6]%p**(i+1)),[str(x) for x in o]); c*=o[-1]
    print(name,'Sha predicted by P =',mp.nstr(mp.mpf(L)*t*t/mp.mpf(Om)/c.numerator*c.denominator,9))
