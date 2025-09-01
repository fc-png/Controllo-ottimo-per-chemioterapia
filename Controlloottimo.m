clear
clc
% dati iniziali
beta=1.5;
p0=12732;
q0=15915;
[tsing,ups,vv,p,q]=singtraj(beta,p0,q0);
tt=linspace(0,tsing,1000);
besttime=tsing;
besteps=tsing;
bestups=ups;
bestcon=vv;
bestp=p;
bestq=q;
besti=1000;
uups=zeros(1000,1);
for i=1:1000
[T,ups,vv,p,q]=controlfab(tt(i),beta,p0,q0);
uups(i)=p(end)+beta*q(end);
if(ups<bestups)
besti=i;
besteps=tt(i);
besttime=T;
bestups=ups;
bestcon=vv;
bestp=p;
bestq=q;

end
end
nfigure=3;
tt1=linspace(0,besttime,length(bestq));
[a,epsindex]=min(abs(ones(length(bestq))*besteps-tt1'));

figure("Name",string(nfigure)+"_"+string(beta)+"ups") 
hold on
plot(tt,uups,'LineWidth',2)
set(gca,"FontSize",15)
 set(gcf,"PaperSize",[50,50])
xlabel("Tempo","FontSize",25)
ylabel("Obiettivo","FontSize",25)
hold off


baseplot
plot(bestq(1:epsindex),bestp(1:epsindex),'red','LineWidth',2);
plot(bestq(epsindex:end),bestp(epsindex:end),'blue','LineWidth',2);
 set(gcf,"PaperSize",[50,50])
set(gcf,"Name",string(nfigure)+"_"+string(beta)+"traj")
set(gca,"FontSize",15)
hold off


figure("Name",string(nfigure)+"_"+string(beta)+"con") 
plot(tt1(1:epsindex),bestcon(1:epsindex),'red','LineWidth',2)
set(gca,"YLim",[-0.1,1.6])
set(gca,"FontSize",15)
hold on
plot(tt1(epsindex:end),bestcon(epsindex:end),'blue','LineWidth',2)
set(gcf,"PaperSize",[50,50])
xlabel("Tempo","FontSize",25)
ylabel("Controllo","FontSize",25)
hold off
