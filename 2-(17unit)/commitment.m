function[x]=commitment(hour,nu,load,sd,x,MDT,MUT,U)
for i=1:hour
        if U*x(:,i)<(load(1,i)+100)
            j=1;
            for k=1:nu
               o(k,1)=sd(nu-k+1,i);
            end
          while j<=nu
               if i==1
                 x(o(j,1),i)=1;
                 j=j+1;
               elseif (x(o(j,1),i-1)==0)&&((i-MDT(1,o(j,1)))>0)
                   if(x(o(j,1),i-MDT(1,o(j,1)):i-1)==0)
                    x(o(j,1),i)=1;
                    j=j+1;
                   else
                        x(o(j,1),i-MDT(1,o(j,1)):i)=1;
                       j=j+1;
                   end
               elseif (x(o(j,1),i-1)==0)&&((i-MDT(1,o(j,1)))<=0)
                    x(j,i)=1;
                    j=j+1;
               elseif x(o(j,1),i-1)==1
                    x(o(j,1),i)=1;
                 j=j+1;
               else
                   j=j+1;
               end
           if U*x(:,i)>=(load(1,i)+100)
               for k=1:nu
                   if (i==1)&&(x(k,i)==1)&&(i+MUT(1,k)-1<=hour)
                        x(k,i+1:i+MUT(1,k)-1)=1;
                   elseif (x(k,i)==1)&&(x(k,i-1)==0)&&(i+MUT(1,k)-1<=hour)
                       x(k,i+1:i+MUT(1,k)-1)=1;
                   elseif (x(k,i)==1)&&(x(k,i-1)==0)&&(i+MUT(1,k)-1>hour)
                       x(k,i+1:hour)=1; 
                   elseif (x(k,i)==1)&&(x(k,i-1)==0)&&(x(k,i-MDT(1,k):i-1)*ones(MDT(1,k),1)~=0)
                       x(k,i-MDT(1,k):i-1)=1;
                   end
               end
               break
           end
           if (j==nu+1)&&(U*x(:,i)<(load(1,i)+100))
               j=1;
           end
        end
        end
    end