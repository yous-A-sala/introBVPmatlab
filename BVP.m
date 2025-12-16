%These will by symbolic calculations in Matlab.
syms x n M;
syms f(x) ps(x,M) cnnum(n) cndemon(n) cn(n);
f(x)=(x^2)-(x^3);
cnnum(n)=int(f(x)*sin(n*pi*x),0,1) 

cndemon(n)=int((sin(n*pi*x))^2,0,1);

cn(n)=cnnum(n)/cndemon(n);
ps(x,M)=symsum(cn(n)*sin(n*pi*x),n,1,M);

%Let's look at graphs of f(x) vs ps(x,M) for different positive integer
%values of M. There should be good agreement on [0,1] as long away from x=1
fplot({f(x),ps(x,2)},[0 1])