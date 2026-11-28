close all
clc
clear all
tic
hour=24;nu=26;np=10;x=zeros(nu,hour);count=1;R=215;itermax=50;iter=1;
[Pbest L U particle particlestartupcost V prioritylist transitioncost load CF MUT MDT sig FLAC beta t]=initialization(np,hour,nu);
for i=1:hour
    for j=1:nu
         alpha(j,i)=1/FLAC(1,j);
    end        
end
[alpha sd]=sort(alpha);
[x]=commitment(hour,nu,load,sd,x,MDT,MUT,U,R);
preserve1=x;
x=preserve1;
for i=1:np
    S=particle(:,:,i);
    [C PEDC]=EDC2(load,S,hour,nu,CF);
    EDCpart(:,:,i)=PEDC;
    cost(i,1)=particlestartupcost(i,1)+C;
end
costpbest=cost;Pbesttransitioncost=transitioncost;Pbeststartupcost=particlestartupcost;
 [gbest costgbest transitioncostgbest particlestartupcostgbest]=comparepbest(Pbest,costpbest,np,Pbesttransitioncost,Pbeststartupcost);
 evaluation(1,1)=costgbest;
for s=1:nu
     if (sig(1,s)>=(100*FLAC(1,s)*MUT(1,s)))&&(MUT(1,s)~=0)
           x(s,:)=1;    
     end  
end
for iter=1:itermax
initialcost=cost;
S=0;
[V]=Modifyvelocity(V,itermax,iter,nu,hour,np,Pbest,gbest,particle);
[newparticle,particlestartupcostupdate,transitioncostupdate]=Modifyposition5(V,nu,np,hour,load,particle,prioritylist,iter,itermax);
for i=1:np
    if newparticle(:,:,i)==particle(:,:,i)   
        costupdate(i,1)=cost(i,1);
    else
         S=newparticle(:,:,i);
         [C PEDC]=EDC2(load,S,hour,nu,CF);
         EDCpart(:,:,i)=PEDC;
         costupdate(i,1)=particlestartupcostupdate(i,1)+C;
    end
end
costupdate;
initialpbest=Pbest;
[gbest Pbest lowestcost costpbest Pbeststartupcost Pbesttransitioncost transitioncostgbest]=updatepbest(costupdate,costpbest,np,newparticle,initialpbest,particlestartupcostupdate,transitioncostupdate,Pbesttransitioncost,Pbeststartupcost);
[LOLP]=Rel(load,gbest,hour,R);
[gbest]=changesomepriority(gbest,hour,nu,load,U,L,sd);
evaluation(1,iter)=lowestcost;
particle=newparticle;
cost=costupdate;
particlestartupcost=particlestartupcostupdate;
transitioncost=transitioncostupdate;
lowestcost;
gbest
lowest=lowestcost
iter;
end
preserve2=x;      
[x]=decommitment(x,hour,nu,load,U,MDT,MUT,sd,R);
for i=1:hour
  for s=1:nu
       if (sig(1,s)>(100*FLAC(1,s)*MUT(1,s)))&&(MUT(1,s)~=0)
          x(s,i)=1;    
       end  
  end
end
[x]=decommitment2(x,hour,nu,load,U,MDT,MUT,sd,L,R);
[x]=min_d_t_repair(x,hour,nu,MDT,MUT);
[stc]=stccalculate(x,hour,nu,MDT,t,sig);
ss=sum(stc);
[D PEDC CH]=EDC(load,x,hour,nu,CF,U,L,sd);
cost=ss+D;
x
lowest=cost
evaluation(1,iter-1:iter)=cost;
[LOLP EUP cum_prob]=reliability(load,x,hour,R);
 disp(num2str(toc))
for i=1:hour
    CC(i,1)=U*x(:,i);
end
for j=1:hour
    AR(1,j)=(U*x(:,j)-load(1,j));
end
UC=x
LOLP1= xlswrite('LOLP.xls',LOLP,'e','A1:A24');
schedule= xlswrite('barname.xls',x(:,2),'e','A1:A26');
schedule= xlswrite('barname.xls',x(:,3),'e','B1:B26');
schedule= xlswrite('barname.xls',x(:,4),'e','C1:C26');
schedule= xlswrite('barname.xls',x(:,5),'e','D1:D26');
schedule= xlswrite('barname.xls',x(:,6),'e','E1:E26');
schedule= xlswrite('barname.xls',x(:,7),'e','F1:F26');
schedule= xlswrite('barname.xls',x(:,8),'e','G1:G26');
schedule= xlswrite('barname.xls',x(:,9),'e','H1:H26');
schedule= xlswrite('barname.xls',x(:,10),'e','I1:I26');
schedule= xlswrite('barname.xls',x(:,11),'e','J1:J26');
schedule= xlswrite('barname.xls',x(:,12),'e','K1:K26');
schedule= xlswrite('barname.xls',x(:,13),'e','L1:L26');
schedule= xlswrite('barname.xls',x(:,14),'e','M1:M26');
schedule= xlswrite('barname.xls',x(:,15),'e','N1:N26');
schedule= xlswrite('barname.xls',x(:,16),'e','O1:O26');
schedule= xlswrite('barname.xls',x(:,17),'e','P1:P26');
schedule= xlswrite('barname.xls',x(:,18),'e','Q1:Q26');
schedule= xlswrite('barname.xls',x(:,19),'e','R1:R26');
schedule= xlswrite('barname.xls',x(:,20),'e','S1:S26');
schedule= xlswrite('barname.xls',x(:,21),'e','T1:T26');
schedule= xlswrite('barname.xls',x(:,22),'e','U1:U26');
schedule= xlswrite('barname.xls',x(:,23),'e','V1:V26');
schedule= xlswrite('barname.xls',x(:,24),'e','W1:W26');
h=1:24;
figure;
plot(h,load);
xlabel('hour');ylabel('load');
figure
plot(1:iter,evaluation)
xlabel('iteration');ylabel('objective function value');
cost
