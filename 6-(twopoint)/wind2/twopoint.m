clear all
clc
v(1,:)=xlsread('wind2.xlsx',1,'B2:B4');v(2,:)=xlsread('wind2.xlsx',1,'C2:C4');v(3,:)=xlsread('wind2.xlsx',1,'D2:D4');v(4,:)=xlsread('wind2.xlsx',1,'E2:E4');v(5,:)=xlsread('wind2.xlsx',1,'F2:F4');v(6,:)=xlsread('wind2.xlsx',1,'G2:G4');v(7,:)=xlsread('wind2.xlsx',1,'H2:H4');v(8,:)=xlsread('wind2.xlsx',1,'I2:I4');v(9,:)=xlsread('wind2.xlsx',1,'J2:J4');v(10,:)=xlsread('wind2.xlsx',1,'K2:K4');v(11,:)=xlsread('wind2.xlsx',1,'L2:L4');v(12,:)=xlsread('wind2.xlsx',1,'M2:M4');v(13,:)=xlsread('wind2.xlsx',1,'N2:N4');v(14,:)=xlsread('wind2.xlsx',1,'O2:O4');v(15,:)=xlsread('wind2.xlsx',1,'P2:P4');v(16,:)=xlsread('wind2.xlsx',1,'Q2:Q4');v(17,:)=xlsread('wind2.xlsx',1,'R2:R4');v(18,:)=xlsread('wind2.xlsx',1,'S2:S4');v(19,:)=xlsread('wind2.xlsx',1,'T2:T4');v(20,:)=xlsread('wind2.xlsx',1,'U2:U4');v(21,:)=xlsread('wind2.xlsx',1,'V2:V4');v(22,:)=xlsread('wind2.xlsx',1,'W2:W4');v(23,:)=xlsread('wind2.xlsx',1,'X2:X4');v(24,:)=xlsread('wind2.xlsx',1,'A2:A4');
for i=1:24
[c,k]=wblfit(v(i,:));
a=wblfit(v(i,:));
dd=c(1)
ss=c(2)
vsp=wblrnd(c(1),c(2),1,100); 
meanh1=mean(vsp);
skewh1=skewness(vsp);
varh1=std(vsp,1);
z1=(skewh1/2)+sqrt(2+(skewh1/2)^2);
z2=(skewh1/2)-sqrt(2+(skewh1/2)^2);
x1(i,1)=meanh1+(z1)*(varh1);
x2(i,1)=meanh1+(z2)*(varh1);
meanh(i,1)=meanh1;
p1(i,1)=(-z2)/(4*sqrt(2+(skewh1/2)^2));
p2(i,1)=(z1)/(4*sqrt(2+(skewh1/2)^2));
pp=p1+p2;
end
x11 = xlswrite('rx2.xls',x1,'eli','A1:A24');
x22 = xlswrite('rx2.xls',x2,'eli','B1:B24');
xmean = xlswrite('rx2.xls',meanh,'eli','C1:C24');
p11 = xlswrite('rx2.xls',p1,'eli','D1:D24');
p22 = xlswrite('rx2.xls',p2,'eli','E1:E24');

