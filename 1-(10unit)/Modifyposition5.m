function [newparticle,particlestartupcostupdate,transitioncostupdate]=Modifyposition5(V,nu,np,hour,load,particle,prioritylist,iter,itermax)
U=[455 455 130 130 162 80 85 55 55 55];C1=[0 0 0 0 0 0 0 0 0 0 0 0];s=1;d1=0;change=0;initialstate=[8 8 -5 -5 -6 -3 -3 -1 -1 -1];
C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;d0=0;transition=[0 0 0 0 0 0 0 0 0 0 0 0];L=[150 150 20 20 25 20 25 10 10 10];
sum=0;MUT=[5 5 2 2 2 2 1 0 0 0];MDT=[5 5 2 2 2 2 1 0 0 0];false=2;true=0;
t=[4 4 2 2 2 2 2 1 1 1];SH=[4500 5000 550 560 900 170 260 30 30 30];SC=[9000 10000 1100 1120 1800 340 520 60 60 60];Tcold=[5 5 4 4 4 2 2 0 0 0];
for P=1:np
        particlestartupcostupdate(P,1)=0; 
     false=2;
    while(false~=0)
   false=2;
  x=particle(:,:,P);change=0;
  for e=1:nu
    j=randi(24,1,1);
  while (j<hour+1)
      if V(e,j,P)>0
          S=2.5*rand;
      elseif V(e,j,P)==0
          S=0.5;
      elseif V(e,j,P)<0
          S=0;
      end
    if rand<S
        x(e,j)=1;
        j=j+1;
        change=change+1;
   else 
        x(e,j)=0;
        j=j+1;
    end
    if (iter<0.85*itermax&&change>2)
        break
    elseif (iter>0.85*itermax&&change>1)
        break
    end
  end
  change=0;
  end
  unit=0;true=0;h=0;
  while(h<hour)
    h=h+1;
    while(true==0)   
         sum=U*x(:,h); 
        if sum<(1.1*load(1,h))
         unit=unit+1 ;
         x(prioritylist(unit,1),h)=1;
        else
            true=1;
        end
    end
     unit=0;true=0;sum=0;
  end 
   h=0;unit=10;
    while(h<hour)
    h=h+1;
    while(true==0)   
         sum=L*x(:,h); 
        if sum>(load(1,h))
         x(prioritylist(unit,1),h)=0;
         unit=unit-1 ;
        else
            true=1;
        end
    end
     unit=10;true=0;sum=0;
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
    for j=1:hour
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
      for i=1:nu
        test=x(i,:);strtcst(i,1)=0;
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
                          strtcst(i,1)=strtcst(i,1)+SH(1,i);
                    else
                         strtcst(i,1)=strtcst(i,1)+SC(1,i);
                    end
                end
          else
               if C0(1,j)<=(MDT(1,i)+Tcold(1,i))
                        strtcst(i,1)=strtcst(i,1)+SH(1,i);
               else
                        strtcst(i,1)=strtcst(i,1)+SC(1,i);
               end
          end
        end
     end
     transitioncostupdate(P,i)=strtcst(i,1);
     particlestartupcostupdate(P,1)=particlestartupcostupdate(P,1)+strtcst(i,1);
      C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;d0=0;transition=[0 0 0 0 0 0 0 0 0 0 0 0];
      end
if(false==2)
    false=0;
    newparticle(:,:,P)=x;   
end
    end
    end
end

 

