close all
clc
clear all
tic
hour=24;nu=17;np=10;x=zeros(nu,hour);count=1;itermax=50;iter=1;count=1;
[Pbest L U particle particlestartupcost V prioritylist transitioncost load FLAC CF MUT MDT beta st]=initialization(np,hour,nu);
for i=1:hour
    for j=1:nu
        a1=min(FLAC)/FLAC(1,j);
        a2=st(1,j)/max(st);
        alpha(j,i)=0.9*a1+0.1*a2;
    end        
   end
[alpha sd]=sort(alpha); %%sort 
[x]=commitment(hour,nu,load,sd,x,MDT,MUT,U);
preserve1=x;
for i=1:np
    S=particle(:,:,i);
    [C PEDC]=EDC2(load,S,hour,nu,CF,U,L);
    EDCpart(:,:,i)=PEDC;
    cost(i,1)=particlestartupcost(i,1)+C;
end
costpbest=cost;Pbesttransitioncost=transitioncost;Pbeststartupcost=particlestartupcost;
 [gbest costgbest transitioncostgbest particlestartupcostgbest]=comparepbest(Pbest,costpbest,np,Pbesttransitioncost,Pbeststartupcost);
 evaluation(1,1)=costgbest;
[FLAC list]=sort(FLAC);sumation=0;b=0;
for j=1:nu
   sumation=sumation+U(1,list(1,j));
   if(sumation<(load+100))
       b=b+1;
   end
end
list2=list(1,1:b);d=1;
[a c]=size(list2);
list3=1:nu;j=1;
for i=1:c
    [a2 c2]=size(list3);
    for j=1:c2
      if list3(1,j)==list2(1,i)
        list3(:,j)=[];break
      end
    end
end
[a2 c2]=size(list3);p=1;
for iter=1:itermax
initialcost=cost;
S=0;
[V]=Modifyvelocity(V,itermax,iter,nu,hour,np,Pbest,gbest,particle);
[newparticle,particlestartupcostupdate,transitioncostupdate]=Modifyposition5(V,nu,np,hour,load,particle,prioritylist,iter,itermax,U,L,MUT,MDT,st);
for i=1:np
    if newparticle(:,:,i)==particle(:,:,i)   
        costupdate(i,1)=cost(i,1);
    else
         S=newparticle(:,:,i);
         [C PEDC]=EDC2(load,S,hour,nu,CF,U,L);
         EDCpart(:,:,i)=PEDC;
         costupdate(i,1)=particlestartupcostupdate(i,1)+C;
    end
end
costupdate;
initialpbest=Pbest;
[gbest Pbest lowestcost costpbest Pbeststartupcost Pbesttransitioncost transitioncostgbest]=updatepbest(costupdate,costpbest,np,newparticle,initialpbest,particlestartupcostupdate,transitioncostupdate,Pbesttransitioncost,Pbeststartupcost);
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
while p<c2
x=preserve1;
%% compare start up cost and operation cost and turn  the unit on if start up cost is high 
for s=1:nu
     if (st(1,s)>(beta(list3(1,p),1)*FLAC(1,s)*MUT(1,s)))&&(MUT(1,s)~=0)
           x(s,:)=1;    
     end  
end
[x]=changesomepriority(x,hour,nu,load,U,L,sd);
preserve2=x;
for iter=1:hour   
[x]=decommitment(x,hour,nu,load,U,MDT,MUT,sd);       
%% compare start up cost and operation cost and turn  the unit on if start up cost is high    
for i=iter:hour
  for s=1:nu
       if (st(1,s)>(beta(list3(1,p)+1,1)*FLAC(1,s)*MUT(1,s)))&&(MUT(1,s)~=0)
          x(s,i)=1;    
       end  
  end
end

[x]=decommitment2(x,hour,nu,load,U,MDT,MUT,sd);
[x]=min_d_t_repair(x,hour,nu,MDT,MUT);
[ss stc]=stccalculate(x,hour,nu,MDT,st); 
[C PEDC CH]=EDC(load,x,hour,nu,CF,U,L);
 cost=ss+C;
  S_cost(:,1,iter)=stc;
  stc=zeros(nu,1);
  F(iter,1)=cost;
  fitness(iter,p)=cost;
 y(:,:,iter)=x;
 x=preserve2;
end
[F order]=sort(F);
finalF(p,1)=F(1,1);
final_sch(:,:,p)=y(:,:,order(1,1));
final_st(:,:,p)=S_cost;
p=p+1;
end
[finalF order]=sort(finalF); 
schedule=final_sch(:,:,order(1,1));
starupcost=final_st(:,:,order(1,1));
 disp(num2str(toc))
 cost=finalF(1,1);
 starupcost
 x=schedule
 lowest=cost
evaluation(1,itermax-2:itermax)=cost;
for i=1:hour
    CC(i,1)=U*x(:,i);
end
for j=1:hour
    AR(1,j)=(U*x(:,j)-load(1,j));
end
h=1:24;
plot(h,AR);
xlabel('hour');ylabel('reserve');
figure;
plot(h,load);
xlabel('hour');ylabel('load');
figure
plot(1:itermax,evaluation)
xlabel('iteration');ylabel('objective function value');

