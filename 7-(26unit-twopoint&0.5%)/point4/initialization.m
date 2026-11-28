function [Pbest L U particle particlestartupcost V prioritylist transitioncost load CF MUT MDT sig FLAC beta t]=initialization(np,hour,nu,load)
U=[400 400 350 197 197 197 155 155 155 155 100 100 100 76 76 76 76 20 20 20 20 12 12 12 12 12];L=[100 100 140 68.95 68.95 68.95 54.25 54.25 54.25 54.25 25 25 25 15.2 15.2 15.2 15.2 4 4 4 4 2.4 2.4 2.4 2.4 2.4];initialstate=[10 10 10 -4 -4 -4 5 5 5 5 -3 -3 -3 3 3 3 3 -1 -1 -1 -1 -1 -1 -1 -1 -1];
MUT=[8 8 8 5 5 5 5 5 5 5 4 4 4 3 3 3 3 0 0 0 0 0 0 0 0 0];MDT=[5 5 5 4 4 4 3 3 3 3 2 2 2 2 2 2 2 0 0 0 0 0 0 0 0 0];t=[10 10 8 8 8 8 6 6 6 6 4 4 4 3 3 3 3 2 2 2 2 1 1 1 1 1];
sig=[500 500 300 200 200 200 150 150 150 150 70 70 70 50 50 50 50 20 20 20 20 0 0 0 0 0];
% load=[1700 1730 1690 1700 1750 1850 2000 2430 2540 2600 2670 2590 2590 2550 2620 2650 2550 2530 2500 2550 2600 2480 2200 1840];

%POINT4
load=[1567,1621,1579,1638,1698,1801,1963,2400,2518,2570,2646,2574,2584,2544,2581,2570,2469,2451,2413,2432,2478,2351,2087,1720];
CF=[311.9102 7.5031 0.0019;310.0021 7.4921 0.0019;177.0575 10.8616 0.0015;260.1760 23.20 0.0026;259.6490 23.1 0.0026;259.1310 23 0.0026;143.5972 10.7583 0.0048;143.3179 10.7367 0.0048;143.0288 10.7154 0.0047;142.7348 10.6940 0.0046;218.7752 18.2 0.005;218.3350 18.1 0.0061;217.8952 18 0.0062;81.6259 13.4073 0.0093;81.4641 13.3805 0.0091;81.2980 13.3538 0.0089;81.1364 13.3272 0.0087;118.8206 37.8896 0.0143;118.4576 37.7770 0.0136;118.1083 37.6637 0.0126; 117.7551 37.5510 0.0110;24.8882 26.0611 0.0285;24.7605 25.9318 0.0284;24.6382 25.80270 0.0280;24.4110 25.6753 0.02649;24.3891 25.5472 0.0253];
sum=0;Vmax=2;Vmin=-2;g=1;initialstate=[10 10 10 -4 -4 -4 5 5 5 5 -3 -3 -3 3 3 3 3 -1 -1 -1 -1 -1 -1 -1 -1 -1];transition=[0 0 0 0 0 0 0 0 0 0 0 0]; d1=0;d0=0;C1=[0 0 0 0 0 0 0 0 0 0 0 0];s=1;C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;
for j=1:nu
     FLAC(1,j)=(CF(j,1)+CF(j,2)*U(1,j)+CF(j,3)*U(1,j)^2)/U(1,j);
   end
   for j=1:nu
    beta(j,1)=sig(1,j)/(FLAC(1,j)*MUT(1,j));
   end
   for P=1:np
    for i=1:nu
        for j=1:hour
            V(i,j,P)=0.1*(rand-rand)*abs(Vmax-Vmin);
        end
    end
end
for i=1:nu
    pricost(i,1)=(CF(i,1)+CF(i,2)*U(1,i)+CF(i,3)*U(1,i)^2)/U(1,i);
end
compaire=sort(pricost);
for i=1:nu
    d=0;g=1;
    while(d==0)
    if pricost(i,1)==compaire(g,1)
        prioritylist(g,1)=i;
        g=g+1;
        d=1;
    else
        g=g+1;
    end
    end
end
for P=1:np
    particlestartupcost(P,1)=0; unit=0;true=0;h=0;
      x=ones(nu,hour);
     while(h<hour)%repairing load and reserve constraint
    h=h+1;
    i=nu;change=0;
    while(true==0)   
         sum=U*x(:,h); 
        if sum<(load(1,h)+210)
         unit=unit+1 ;
         x(prioritylist(unit,1),h)=1;
        else
            true=1;
        end
    end
     unit=0;true=0;sum=0;
     end
     Ton=zeros(nu,hour);Toff=zeros(nu,hour);
    for i=1:nu
        for j=1:hour
            if j==1
               if (x(i,j)==1&&initialstate(1,i)>0)
                   Ton(i,j)=1+initialstate(1,i);
                   Toff(i,j)=0;
                elseif (x(i,j)==1&&(initialstate(1,i)<0))
                        Ton(i,j)=1;
                        Toff(i,j)=0;
                end  
                if (x(i,j)==0&&initialstate(1,i)<0)
                   Ton(i,j)=0;
                   Toff(i,j)=1-initialstate(1,i);
                elseif (x(i,j)==0&&(initialstate(1,i)>0))
                        Ton(i,j)=0;
                        Toff(i,j)=1;
                end         
            else
               if x(i,j)==1
                   Ton(i,j)=Ton(i,j-1)+1;
                   Toff(i,j)=0;
               else
                   Ton(i,j)=0;
                   Toff(i,j)=Toff(i,j-1)+1;
               end
            end
        end
    end
    d=0;
    for i=1:nu
        for j=2:hour  
            if (x(i,j)==0&&x(i,j-1)==1&&Ton(i,j-1)<MUT(1,i))
               x(i,j)=1;
            end
            if (x(i,j)==0&&x(i,j-1)==1&&j+MDT(1,i)-1<=hour&&Toff(i,j+MDT(1,i)-1)<MDT(1,i))
               x(i,j)=1;
            end
            for k=j:hour
                d=d+x(i,j);
            end
        end
    end
    Ton=zeros(nu,hour);Toff=zeros(nu,hour);
    for i=1:nu
        for j=1:hour
            if j==1
              if (x(i,j)==1&&initialstate(1,i)>0)
                   Ton(i,j)=1+initialstate(1,i);
                   Toff(i,j)=0;
                elseif (x(i,j)==1&&(initialstate(1,i)<0))
                        Ton(i,j)=1;
                        Toff(i,j)=0;
                end  
                if (x(i,j)==0&&initialstate(1,i)<0)
                   Ton(i,j)=0;
                   Toff(i,j)=1-initialstate(1,i);
                elseif (x(i,j)==0&&(initialstate(1,i)>0))
                        Ton(i,j)=0;
                        Toff(i,j)=1;
                end       
            else
               if x(i,j)==1
                   Ton(i,j)=Ton(i,j-1)+1;
                   Toff(i,j)=0;
               else
                   Ton(i,j)=0;
                   Toff(i,j)=Toff(i,j-1)+1;
               end
            end
        end
    end
    for j=1:hour%decommiting
        k=nu;a=1;SS=zeros(1,nu);
    while(k>0)
        if x(prioritylist(k,1),j)==1
         SS(1,a)=prioritylist(k,1);
         a=a+1;
         k=k-1;
        else
        k=k-1;
        end
    end
        SSnew=SS;
        for i=1:nu
        R(1,j)=U(1,:)*x(:,j)-(load(1,j)+210);
        for n=1:a-1
        if R(1,j)>U(1,SSnew(1,n))
            if (MDT(1,SSnew(1,n))+j)<hour
                if j==1
                   if (Toff(SSnew(1,n),MDT(1,SSnew(1,n))+j)>=(MDT(1,SSnew(1,n))-1))
                     x(SSnew(1,n),j)=0;
                     R(1,j)=R(1,j)-U(1,SSnew(1,n));
                   end
                else    
                  if (Toff(SSnew(1,n),MDT(1,SSnew(1,n))+j)>=MDT(1,SSnew(1,n))&&Ton(SSnew(1,n),j-1)>=MUT(1,SSnew(1,n)))
                   x(SSnew(1,n),j)=0;
                   R(1,j)=R(1,j)-U(1,SSnew(1,n));
                  end
                end
            end
        end
        end
        end
    end%decommiting
    for i=1:nu
        initialstrtcst(i,1)=0;
         test=x(i,:);   
       for j=1:hour
         if test(1,j)==0
            C0(1,m)=C0(1,m)+1;
         end
         if test(1,j)==1
           if(j~=1)
              if test(1,j-1)==0
                transition(1,m)=j;
                   m=m+1;
              end
           end
         end
      end
      for j=1:12
         if C0(1,j)~=0;
          d0=d0+1;
         end
      end
      if test(1,hour)==0
          d0=d0-1;
      end
       for j=1:d0
        if transition(1,j)~=0
          if transition(1,j)-C0(1,j)-1==0
                if (initialstate(1,i)<0&&test(1,1)==0)
                          initialstrtcst(i,1)= initialstrtcst(i,1)+sig(1,i)+sig(1,i)*(1-exp(-(C0(1,j)-initialstate(1,i))/t(1,i)));
                else
                          initialstrtcst(i,1)= initialstrtcst(i,1)+sig(1,i)+sig(1,i)*(1-exp(-(C0(1,j))/t(1,i)));           
                end
          else
                         initialstrtcst(i,1)= initialstrtcst(i,1)+sig(1,i)+sig(1,i)*(1-exp(-(C0(1,j))/t(1,i)));
          end
        end
       end
     transitioncost(P,i)=initialstrtcst(i,1);
      C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;d0=0;transition=[0 0 0 0 0 0 0 0 0 0 0 0];
      particlestartupcost(P,1)=particlestartupcost(P,1)+initialstrtcst(i,1);
    end
    particle(:,:,P)=x;
   Pbest(:,:,P)=x;        
end
end