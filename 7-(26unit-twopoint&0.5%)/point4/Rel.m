function [LOLP]=reliability(load,x,hour,R)
FOR=[0.02 0.02 0.02 0.02 0.02 0.1 0.1 0.1 0.1 0.02 0.02 0.02 0.02 0.04 0.04 0.04 0.04 0.04 0.04 0.04 0.05 0.05 0.05 0.08 0.12 0.12];% forced outage rate
c=[400 400 350 197 197 197 155 155 155 155 100 100 100 76 76 76 76 20 20 20 20 12 12 12 12 12];%capacity of units
inc_load=sort(load);EUP=zeros(hour,1);LOLP=zeros(hour,1);EUP=zeros(hour,1);
for b=1:hour
State=x(:,b);Capacity=0;in_prob=[];lastin_prob=[];
Capacity=c*State(:,1);
cap_out=0:Capacity-1;n=Capacity;lastin_prob=zeros(1,n);lastin_prob(1,1)=1;cum_prob=zeros(1,n);in_prob=zeros(1,n);%some parameters defined to calculate probabilities
for i=1:26
    if State(i,1)==1
    for j=1:403 
         P1=0;P2=0;
         for k=1:50
             if (cap_out(1,j)-c(1,i)==cap_out(1,k))
                 P1=lastin_prob(1,k);
                 break;
             end
         end
         for k=1:50
             if (cap_out(1,j)==cap_out(1,k))
                 P2=lastin_prob(1,k); 
                 break;
             end
         end
           in_prob(1,j)= FOR(1,i)*P1+(1-FOR(1,i))*P2;
    end
      lastin_prob(1,:)=in_prob(1,:);
    end
end
     LOLP(b,1)= LOLP(b,1)+in_prob(1,i+1);
end

