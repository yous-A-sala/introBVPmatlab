%These will by symbolic calculations in Matlab. This one is cosine series!!
syms x n M;
syms f(x) ps(x,M) ps2(x,M) cnnum(n) cndemon(n) cnnum2(n) cndemon2(n) cn(n);
f(x)=(x^2)-(x^3);
%cnnum(n)=int(f(x)*sin(n*pi*x),0,1) 

%cndemon(n)=int((sin(n*pi*x))^2,0,1);

cnnum2(n)=int(f(x)*cos(n*x),0,pi);

cndemon2(n)=int((cos(n*x))^2,0,pi)

conum(n)=int(f(x),0,pi) % BOTH C0 IS FOR COSINE SERIES for adjustment

codenom(n)=int(((x/x)^2),0,pi)

co(n)=conum(n)/codenom(n)
cn(n)=cnnum2(n)/cndemon2(n)
%ps(x,M)=symsum(cn(n)*sin(n*pi*x),n,1,M);
ps2(x,M)=co(n)+symsum(cn(n)*cos(n*x),n,1,M)

%Let's look at graphs of f(x) vs ps(x,M) for different positive integer
%values of M. There should be good agreement on [0,1] as long away from x=1
fplot({f(x),ps2(x,10)},[0 pi])