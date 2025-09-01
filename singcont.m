function sc=singcont(p,q)
x=p/q;
% Parametri
phi=4;
eta=1;
theta=(2/3)*(phi/(phi-eta));
mu=0.02;
b=5.85;
d=0.00873;
v_max=1.5;
z_max=0.75;
xi=0.192;
num1=(d*p^(2/3))*((2/3)*xi*(1-theta*log(x))-xi*theta+(theta^2)*(d*p^(2/3)));
num2=b*x*(xi*log(x)+b*x-mu-(1+theta)*(d*p^(2/3)));
num=num1+num2;
den=(phi-eta)*(b*x-(theta^2) * (d*p^(2/3)));
sc=-num/den;