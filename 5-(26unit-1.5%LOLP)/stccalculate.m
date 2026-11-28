function[stc]=stccalculate(x,hour,nu,MDT,t,sig)
U=[400 400 350 197 197 197 155 155 155 155 100 100 100 76 76 76 76 20 20 20 20 12 12 12 12 12];L=[100 100 140 68.95 68.95 68.95 54.25 54.25 54.25 54.25 25 25 25 15.2 15.2 15.2 15.2 4 4 4 4 2.4 2.4 2.4 2.4 2.4];Vmax=2;Vmin=-2;g=1;initialstate=[10 10 10 -4 -4 -4 5 5 5 5 -3 -3 -3 3 3 3 3 -1 -1 -1 -1 -1 -1 -1 -1 -1];
sum=0;MUT=[8 8 8 5 5 5 5 5 5 5 4 4 4 3 3 3 3 0 0 0 0 0 0 0 0 0];MDT=[5 5 5 4 4 4 3 3 3 3 2 2 2 2 2 2 2 0 0 0 0 0 0 0 0 0];t=[10 10 8 8 8 8 6 6 6 6 4 4 4 3 3 3 3 2 2 2 2 1 1 1 1 1];transition=[0 0 0 0 0 0 0 0 0 0 0 0];
d1=0;d0=0;C1=[0 0 0 0 0 0 0 0 0 0 0 0];s=1;C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;sig=[500 500 300 200 200 200 150 150 150 150 70 70 70 50 50 50 50 20 20 20 20 0 0 0 0 0];del=[500 500 300 200 200 200 150 150 150 150 70 70 70 50 50 50 50 20 20 20 20 0 0 0 0 0];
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
                          initialstrtcst(i,1)= initialstrtcst(i,1)+sig(1,i)+del(1,i)*(1-exp(-(C0(1,j)-initialstate(1,i))/t(1,i)));
                else
                          initialstrtcst(i,1)= initialstrtcst(i,1)+sig(1,i)+del(1,i)*(1-exp(-(C0(1,j))/t(1,i)));           
                end
          else
                         initialstrtcst(i,1)= initialstrtcst(i,1)+sig(1,i)+del(1,i)*(1-exp(-(C0(1,j))/t(1,i)));
          end
        end
       end
     stc(i,1)=initialstrtcst(i,1);
      C0=[0 0 0 0 0 0 0 0 0 0 0 0];m=1;d0=0;transition=[0 0 0 0 0 0 0 0 0 0 0 0];
  end