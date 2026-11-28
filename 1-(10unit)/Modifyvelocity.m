function [V]=Modifyvelocity(V,itermax,iter,nu,hour,np,Pbest,gbest,particle)
wmax=0.9;wmin=0.4;c1=2;c2=2;Vmax=2;Vmin=-2;
w=wmax-((wmax-wmin)/itermax)*iter;
for i=1:nu
    for j=1:hour
        for z=1:np
            V(i,j,z)= w*V(i,j,z)+c1*rand()*(Pbest(i,j,z)-particle(i,j,z))+c2*rand()*(gbest(i,j)-particle(i,j,z));
            if V(i,j,z)>Vmax
           V(i,j,z)=Vmax;
        elseif V(i,j,z)<Vmin
            V(i,j,z)=Vmin;
           end
        end
    end
end
end
