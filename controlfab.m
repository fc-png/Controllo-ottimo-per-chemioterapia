
function [T,ups,vv,pp,qq]=controlfab(eps,beta,p0,q0)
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

%dati iniziali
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
T=0;
Omega=@(p,q) b.*(p./q)-mu-(d.*(p.^(2/3)))-(xi./beta)*(p./q)*log(p./q);

while(z<z_max)
    i=i+1;
    pp(i)=p;
    qq(i)=q;
    if(T<=eps)
        v(i)=singcont(p,q);
    else
        v(i)=v_max;
    end
    [r,s]=dyn(p,q,v(i));
    p=p+dt*r;
    q=q+dt*s;
    z=z+v(i)*dt;
    T=T+dt;
end
T=T-dt;
if(beta>=0.6945)
    disp("tratto nullo")
    Omega(p,q)
    while(abs(Omega(p,q))>0.0001)
        i=i+1;
        T=T+dt;
        v(i)=0;
        pp(i)=p;
        qq(i)=q;
        [r,s]=dyn(p,q,v(i));
        p=p+dt*r;
        q=q+dt*s;
    end
end
tt=linspace(0,i*dt,i);
ups=pp(i)+beta*qq(i);
vv=v(1:i);
qq=qq(1:i);
pp=pp(1:i);
% eq=((b-mu)/d)^(3/2);
%S=@(x,y) d.*y.^(2/3)-(b*(y./x).*(1-log(y./x))-mu)./(1-theta.*log(y./x));
% figure
% fimplicit(S,[0,eq],'blue');
% hold on
% plot(qq,pp)
% hold off
% figure
% plot(tt,qq)


 

