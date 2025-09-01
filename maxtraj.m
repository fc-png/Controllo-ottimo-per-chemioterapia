function [T,ups,vv,pp,qq]=maxtraj(beta)
% Parametri
tsing=singtraj(0);
phi=4;
eta=1;
theta=(2/3)*(phi/(phi-eta));
mu=0.02;
b=5.85;
d=0.00873;
v_max=1.5;
z_max=0.75;
xi=0.192;

%dati iniziali
p0=12732;
q0=15915;
dt=0.0001;
days=2;
top=days/dt;

v=zeros(top,1);
z=0;
pp=zeros(top,1);
qq=zeros(top,1);
p=p0;
q=q0;
i=0;
T=-dt;

while( T<=tsing)
     T=T+dt;
     i=i+1;     
     if(z<z_max)
     v(i)=v_max;
     end
     pp(i)=p;
   qq(i)=q;
   [r,s]=dyn(p,q,v(i));
   p=p+dt*r;
   q=q+dt*s;
   z=z+v(i)*dt;
end
tt=linspace(0,i*dt,i);
ups=pp(i)+beta*qq(i);
vv=v(1:i);
qq=qq(1:i);
pp=pp(1:i);