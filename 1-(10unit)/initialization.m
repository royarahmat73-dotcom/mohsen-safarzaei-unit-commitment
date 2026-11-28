function [Pbest L U particle particlestartupcost V prioritylist transitioncost load CF MUT MDT FLAC beta SC SH t]=initialization(np,hour,nu,load)
CF=[1000 16.19 0.00048;970 17.26 0.00031;700 16.60 0.002;680 16.50 0.00211;450 19.70 0.00398;370 22.26 0.00712; 480 27.740 0.00079;660 25.92 0.00413;665 27.27 0.00222;670 27.79 0.00173];
L=[150 150 20 20 25 20 25 10 10 10];U=[455 455 130 130 162 80 85 55 55 55];initialstate=[8 8 -5 -5 -6 -3 -3 -1 -1 -1];
MUT=[8 8 5 5 6 3 3 1 1 1];MDT=[8 8 5 5 6 3 3 1 1 1];Tcold=[5 5 4 4 4 2 2 0 0 0];
SH=[4500 5000 550 560 900 170 260 30 30 30];SC=[9000 10000 1100 1120 1800 340 520 60 60 60];t=[5 5 4 4 4 2 2 0 0 0];
load=[700 750 850 950 1000 1100 1150 1200 1300 1400 1450 1500 1400 1300 1200 1050 1000 1100 1200 1400 1300 1100 900 800];
sum=0;Vmax=2;Vmin=-2;g=1;transition=[0 0 0 0 0 0 0 0 0 0 0 0]; d1=0;d0=0;C1=[0 0 0 0 0 0 0 0 0 0 0 0];s=1;C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;
for j=1:nu
     FLAC(1,j)=(CF(j,1)+CF(j,2)*U(1,j)+CF(j,3)*U(1,j)^2)/U(1,j);
end
for j=1:nu
    beta(j,1)=SC(1,j)/(FLAC(1,j)*MUT(1,j));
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
    particlestartupcost(P,1)=0; unit=0;true=0;h=0;x=zeros(nu,hour);
    while(h<hour)
    h=h+1;
    i=10;change=0;
    while(true==0)   
         sum=U*x(:,h); 
        if sum<(load(1,h)+0.1*load(1,h))
         unit=unit+1 ;
         x(prioritylist(unit,1),h)=1;
        else
            true=1;
        end
    end 
    true=0;sum=0;unit=0;
    end
   Ton=zeros(nu,hour);Toff=zeros(nu,hour);%repairing up and down time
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
    for j=1:hour%decommitment
        k=10;a=1;SS=zeros(1,nu);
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
        R(1,j)=U(1,:)*x(:,j)-1.1*load(1,j);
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
      Ton=zeros(nu,hour);Toff=zeros(nu,hour);
    for i=1:nu
        for j=1:hour
            if j==1
                if x(i,j)==1
                   Ton(i,j)=1;
                   Toff(i,j)=0;
                else
                    if (x(i,j+1)==1&&MDT(1,i)>0)
                        x(i,j)=1;
                        Ton(i,j)=1;
                        Toff(i,j)=0;
                    else
                        Ton(i,j)=0;
                        Toff(i,j)=1;
                    end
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
    n=3;
    while (n>0)
    for i=1:10
       for j=1:hour
           if Toff(i,j)==MDT(1,i)+Tcold(1,i)+1
               if (((MDT(1,i)+Tcold(1,i)+j)<hour)&&MDT(1,i)~=0)
                    x(i,MDT(1,i)+Tcold(1,i)+j)=1;
               end
           end
       end
    end 
    n=n-1;
    end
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
                    if (C0(1,j)-initialstate(1,i))<=(MDT(1,i)+Tcold(1,i))
                          initialstrtcst(i,1)= initialstrtcst(i,1)+SH(1,i);
                    else
                          initialstrtcst(i,1)= initialstrtcst(i,1)+SC(1,i);
                    end
                end
          else
               if C0(1,j)<=(MDT(1,i)+Tcold(1,i))
                         initialstrtcst(i,1)= initialstrtcst(i,1)+SH(1,i);
               else
                         initialstrtcst(i,1)= initialstrtcst(i,1)+SC(1,i);
               end
          end
        end
     end
     if test(1,1)==1
           if initialstate(1,i)<0
               if abs(initialstate(1,i))<=(MDT(1,i)+Tcold(1,i))
                       initialstrtcst(i,1)= initialstrtcst(i,1)+SH(1,i);
               else
                       initialstrtcst(i,1)= initialstrtcst(i,1)+SC(1,i); 
               end 
           end
     end 
     transitioncost(P,i)=initialstrtcst(i,1);%%transition cost of each unit
      C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;d0=0;transition=[0 0 0 0 0 0 0 0 0 0 0 0];
      particlestartupcost(P,1)=particlestartupcost(P,1)+initialstrtcst(i,1);
    end
    particle(:,:,P)=x;
   Pbest(:,:,P)=x;        
end
end