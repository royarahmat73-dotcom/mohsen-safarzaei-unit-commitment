function[gbest]=changesomepriority(gbest,hour,nu,load,U,L,sd) 
i=hour;x=gbest;
        while i>0
            j=nu;
            while j>0
               if x(sd(j,i),i)==0
                   break
               else
                   j=j-1;
               end
            end
            j=j+1;
            if (U(1,:)*x(:,i)-load(1,i)-U(1,sd(j,i)))<L(1,sd(j,i))&&(U(1,:)*x(:,i)-load(1,i)-U(1,sd(j,i)))>0
                 x(sd(j,i),i)=0;
            for s=1:nu
              if i>1&&x(s,i)==0&&x(s,i-1)==1&& L(1,s)<L(1,sd(j,i))
                          x(s,i)=1;
                          break
               end
            end
           end
            i=i-1;
        end