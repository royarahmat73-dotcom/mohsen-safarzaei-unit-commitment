function[ss stc]=stccalculate(x,hour,nu,MDT,st)
stc=zeros(nu,1);
 for i=2:hour        
        for j=1:nu
            if (x(j,i)==1)&&(x(j,i-1)==0)
                  stc(j,1)=stc(j,1)+st(1,j); 
            end
        end        
end  
ss=sum(stc);