function[ss stc]=stccalculate(x,hour,nu,MDT,SC,SH,t)
stc=zeros(1,hour);initialstate=[8 8 -5 -5 -6 -3 -3 -1 -1 -1];
for j=1:nu
   for i=2:hour        
            if (x(j,i)==1)&&(i>t(1,j)+MDT(1,j)+1)
                if(x(j,i-t(1,j)-MDT(1,j)-1:i-1)==0)
                  stc(1,i)=stc(1,i)+SC(1,j);
                elseif  x(j,i)==1&&x(j,i-1)==0
                   stc(1,i)=stc(1,i)+SH(1,j);
                end
            elseif x(j,i)==1&&(x(j,1:i-1)*ones(i-1,1)==0)&&((i-1-initialstate(1,j))>t(1,j)+MDT(1,j))
               stc(1,i)=stc(1,i)+SC(1,j); 
            elseif x(j,i)==1&&x(j,i-1)==0
                stc(1,i)=stc(1,i)+SH(1,j); 
            end
        end        
end  
ss=sum(stc);