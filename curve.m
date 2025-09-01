function [SS]=curve
phi=4;
eta=1;
theta=(2/3)*(phi/(phi-eta));
mu=0.02;
b=5.85;
d=0.00873;
v_max=1.5;
z_max=0.75;
xi=0.192;
eq=((b-mu)/d)^(3/2);
n=10000;
 S=@(x,y) d.*y.^(2/3)-(b*(y./x).*(1-log(y./x))-mu)./(1-theta.*log(y./x));

 A=linspace(0.001,eq,n);
 SS=zeros(n,1);
 for i=n/20:n
     Sm=@(x) S(A(i),x);  
     SS(i)=fzero(Sm,[0.0001,A(i)]) ;
           
       
 end

        
        
% figure;
% plot(A,SS)