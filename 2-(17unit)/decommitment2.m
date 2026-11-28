function[x]=decommitment(x,hour,nu,load,U,MDT,MUT,sd)  
i=hour;
        while i>0
            for j=1:nu
               if ((U*x(:,i)-(load(1,i)+100))>U(1,sd(j,i)))&&(i-MDT(1,sd(j,i))>=0)
                   if  x(sd(j,i),i-MDT(1,sd(j,i))+1:i-1)==0
                     x(sd(j,i),i)=0;
                   elseif (i+MDT(1,sd(j,i))-1<=hour)
                       if x(sd(j,i),i+1:i+MDT(1,sd(j,i))-1)==0
                         x(sd(j,i),i)=0;  
                       end
                   elseif i==hour
                       x(sd(j,i),i)=0;  
                   elseif x(sd(j,i),i+1:hour)==0
                        x(sd(j,i),i)=0;  
                   end
               end
            end
            i=i-1;
        end
        