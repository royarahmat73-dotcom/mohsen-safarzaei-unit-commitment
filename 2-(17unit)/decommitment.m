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
        for i=1:hour
            for j=1:nu
             if ((U*x(:,i)-(load(1,i)+100))>U(1,sd(j,i)))&&(i==1)
                 x(sd(j,i),i)=0;   
             elseif ((U*x(:,i)-(load(1,i)+100))>U(1,sd(j,i)))
                 if(x(sd(j,i),1:i-1)==0)
                  x(sd(j,i),i)=0;  
                 elseif ((i+MDT(1,sd(j,i))-1)<=hour)
                      cc=0;
                     for k=i+1:i+MDT(1,sd(j,i))-1
                         if(U*x(:,k)-(load(1,k)+100))>U(1,sd(j,k))
                             cc=cc+1;
                         else
                             cc=0; break;
                         end
                     end
                     if (cc==MDT(1,sd(j,i))-1)&&((i-MUT(1,sd(j,i)))>0)
                         if ((x(sd(j,i),i-MUT(1,sd(j,i)):i-1)*ones(MUT(1,sd(j,i)),1))==sum(ones(1,MUT(1,sd(j,i)))))
                          x(sd(j,i),i:i+MDT(1,sd(j,i))-1)=0;  
                         end
                     end
                 end
                 if ((i-MDT(1,sd(j,i)))>0)
                    if (x(sd(j,i),i-MDT(1,sd(j,i)):i-1)==0)
                     x(sd(j,i),i)=0; 
                    end
                 end
             end
            end
        end