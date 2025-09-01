function [r,s]=dyn(p,q,v)

phi=4;
eta=1;
theta=(2/3)*(phi/(phi-eta));
mu=0.02;
b=5.85;
d=0.00873;
v_max=1.5;
z_max=0.75;
xi=0.192;
r=-xi*p*log(p/q)-phi*p*v;
s=b*p-(mu+d*p^(2/3))*q-eta*q*v;
