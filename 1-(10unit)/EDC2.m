function [C PEDC]=EDC2(load,S,hour,nu,CF,U,L)
P=[0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0];e=100;C=0;
for b=1:hour
     State=S(:,b);e=100;
    lamb=30;summ=0;sig=0;
while(abs(e)>0.03)
    for i=1:nu
        if State(i,1)==1
          P(i,1)=(lamb-CF(i,2))/(2*CF(i,3));
        end
        if State(i,1)==1
            if(P(i,1)>U(1,i))
              P(i,1)=U(1,i);
            elseif P(i,1)<L(1,i)
              P(i,1)=L(1,i);
            end
        end
            summ=summ+P(i,1);
            sig=sig+1/CF(i,3);
    end
    e=load(1,b)-summ;
    deltalamb=e/(sig/2);
    summ=0;sig=0;
    lamb=lamb+deltalamb;
end
for i=1:nu
      if State(i,1)==1
      C=C+CF(i,1)+CF(i,2)*P(i,1)+CF(i,3)*(P(i,1)^2);
      end
end
PEDC(:,b)=P;
P=[0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0;0];
end
C=C;
