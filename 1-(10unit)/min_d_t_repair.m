function [x]=min_d_t_repair(x,hour,nu,MDT,MUT)
 for m=2:hour
        for k=1:nu
          if (x(k,m)==1)&&(x(k,m-1)==0)&&((m-MDT(1,k))>0)&&(x(k,m-MDT(1,k):m-1)*ones(MDT(1,k),1)~=0)
                 x(k,m-MDT(1,k):m-1)=1;
          end
          if (x(k,m)==0)&&(x(k,m-1)==1)&&((m-MUT(1,k))>0)&&(x(k,m-MUT(1,k):m-1)*ones(MUT(1,k),1)~=sum(ones(MUT(1,k),1)))
                 x(k,m-MUT(1,k):m-1)=1;
          end
          if (x(k,m)==0)&&(x(k,m-1)==1)&&((m-MUT(1,k))==0)
                x(k,1:MUT(1,k))=1;
          end
        end
 end