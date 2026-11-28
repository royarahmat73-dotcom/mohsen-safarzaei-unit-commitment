close all
clc
clear all
tic
hour=24;nu=26;np=10;x=zeros(nu,hour);count=1;R=110;itermax=50;iter=1;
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
h=1:24;
plot(h,AR);
xlabel('hour');ylabel('reserve');
figure;
plot(h,load);
xlabel('hour');ylabel('load');
figure
plot(1:iter,evaluation)
xlabel('iteration');ylabel('objective function value');
cost
