function [gbest costgbest transitioncostgbest particlestartupcostgbest]=comparepbest(Pbest,costpbest,np,Pbesttransitioncost,Pbeststartupcost)
  c=sort(costpbest);
for i=1:np
      if c(1,1)==costpbest(i,1)
          gbest=Pbest(:,:,i);
          transitioncostgbest=Pbesttransitioncost(i,:);
          costgbest=costpbest(i,1);
          particlestartupcostgbest=Pbeststartupcost(i,1);
      end
end
end
    