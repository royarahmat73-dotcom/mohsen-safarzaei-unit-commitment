function [D PEDC CH]=EDC(load,x,hour,nu,CF,U,L,sd)
P=zeros(nu,1);e=100;D=0;CH=zeros(1,hour);er=693.709;
for b=1:hour
     State=x(:,b);e=100;
    lamb=30;summ=0;sig=0;
while(abs(e)>0.00005)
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
      CH(1,b)=CH(1,b)+(CF(i,1)+CF(i,2)*P(i,1)+CF(i,3)*(P(i,1)^2));
      end
end
D=D+CH(1,b)+er;
PEDC(:,b)=P;
P=zeros(nu,1);
end
