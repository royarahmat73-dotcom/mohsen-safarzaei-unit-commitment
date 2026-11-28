function [Pbest L U particle particlestartupcost V prioritylist transitioncost load FLAC CF MUT MDT beta st]=initialization(np,hour,nu)
load=[2062 1823 1711 1631 1617 1616 1698 2068 2336 2503 2499 2454 2588 2382 2494 2492 2514 2593 2699 2634 2544 2392 2189 2337];
CF=[200 9.8 0.000903; 157 10.7 0.000903; 800 13.6 0.000903; 547 14.8 0.001457; 532 15.2 0.001323; 532 16.1 0.005040; 590 16.1 0.005040; 612 16.4 0.032397; 580 17.1 0.032397;377 17.1 0.004701; 670 17.7 0.003498; 910 18.3 0.021183; 155 19.5 0.005576; 170 20 0.000875; 658 22.1 0.000938; 297 24.8 0.002441; 103 25.2 0.000764];
L=[100 130 120 95 37 37 17 25 54 58 14 22 55 64 14 52 28];U=[330 298 154 123 234 246 91 95 274 276 82 159 114 126 100 118 62];
MUT=[8 8 8 6 4 2 5 2 4 2 2 1 1 1 4 4 2];MDT=[6 5 2 4 4 4 2 2 6 6 2 4 1 2 1 1 3];transition=[0 0 0 0 0 0 0 0 0 0 0 0];Vmax=2;Vmin=-2; d1=0;d0=0;C1=[0 0 0 0 0 0 0 0 0 0 0 0];s=1;C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;
st=[5552 4987 2453 989 2675 2985 3334 3789 2976 2543 3245 2650 500 500 2870 701 632];stc=zeros(nu,1);initialstrtcst=zeros(nu,1);initialstate=[-1 -1 -1 -1 -1 -2 -2 -2 -3 -4 -4 -4 -3 -3 -3 -3 -3];
   for j=1:nu
     FLAC(1,j)=(CF(j,1)+CF(j,2)*U(1,j)+CF(j,3)*U(1,j)^2)/U(1,j);
   end
   for j=1:nu
    beta(j,1)=st(1,j)/(FLAC(1,j)*MUT(1,j));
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
      x=zeros(nu,hour);
     while(h<hour)%repairing load and reserve constraint
    h=h+1;
    i=nu;change=0;
    while(true==0)   
         sum=U*x(:,h); 
        if sum<(load(1,h)+100)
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
        R(1,j)=U(1,:)*x(:,j)-(load(1,j)+100);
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
                initialstrtcst(i,1)= initialstrtcst(i,1)+st(1,i);           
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