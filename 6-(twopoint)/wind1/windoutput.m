clear all
clc
v=xlsread('rx2.xls','eli','A1:A24');
Vcin=4;Vr=15;Pr=2;Vcout=25;
A=(1/(Vcin-Vr)^2)*(Vcin*(Vcin+Vr)-4*Vcin*Vr*((Vcin+Vr)/(2*Vr))^3);
B=(1/(Vcin-Vr)^2)*(4*(Vcin+Vr)*(((Vcin+Vr)/(2*Vr))^3)-(3*Vcin+Vr));
C=(1/(Vcin-Vr)^2)*(2-4*((Vcin+Vr)/(2*Vr))^3);
for i=1:24
    if v(i,1)<Vcin
        Pout(i,1)=0;
    elseif Vcin<=v(i,1)&&v(i,1)<Vr
          Pout(i,1)=50*Pr*(A+B*v(i,1)+C*(v(i,1)^2));
    elseif Vcin<=v(i,1)&&v(i,1)<=Vcout
        Pout(i,1)=50*Pr;
    elseif Vcout<v(i,1)
         Pout(i,1)=0;
    end
end
P1 = xlswrite('rx2.xls',Pout,'eli','H1:H24');
v=xlsread('rx2.xls','eli','B1:B24');
for i=1:24
    if v(i,1)<Vcin
        Pout(i,1)=0;
    elseif Vcin<=v(i,1)&&v(i,1)<Vr
          Pout(i,1)=50*Pr*(A+B*v(i,1)+C*(v(i,1)^2));
    elseif Vcin<=v(i,1)&&v(i,1)<=Vcout
        Pout(i,1)=50*Pr;
    elseif Vcout<v(i,1)
         Pout(i,1)=0;
    end
end
P2 = xlswrite('rx2.xls',Pout,'eli','I1:I24');
v=xlsread('rx2.xls','eli','C1:C24');
for i=1:24
    if v(i,1)<Vcin
        Pout(i,1)=0;
    elseif Vcin<=v(i,1)&&v(i,1)<Vr
          Pout(i,1)=50*Pr*(A+B*v(i,1)+C*(v(i,1)^2));
    elseif Vcin<=v(i,1)&&v(i,1)<=Vcout
        Pout(i,1)=50*Pr;
    elseif Vcout<v(i,1)
         Pout(i,1)=0;
    end
end
P2 = xlswrite('rx2.xls',Pout,'eli','J1:J24');
