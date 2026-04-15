function [HoleSiteIdx,DiffusionSiteIdx,Lattice]=Diffuse(HoleSiteIdx,DiffusionSiteIdx,Lattice,NeighboringCheckRadius,Active,Surface,k_2)
    %For each site with a hole
    for kk=1:size(HoleSiteIdx,1)
        DiffusionSiteIdx=[];
        if k_2>rand %Defuse the carrier
            RelativeHoleSites=NeighboringCheckRadius+HoleSiteIdx(kk,:);
            for x=1:size(RelativeHoleSites,1)
    
                %Wrap Columns
                if RelativeHoleSites(x,2)<1
                    RelativeHoleSites(x,2)=RelativeHoleSites(x,2)+size(Lattice,2);
                elseif RelativeHoleSites(x,2)>size(Lattice,2)
                    RelativeHoleSites(x,2)=RelativeHoleSites(x,2)-size(Lattice,2);
                end
    
                %Determine what sites can recieve a carrier
                if RelativeHoleSites(x,1)>0 && RelativeHoleSites(x,1)<size(Lattice,1)  %Check if row is within bounds
                    if mod(Lattice(RelativeHoleSites(x,1),RelativeHoleSites(x,2)),100)==Active || mod(Lattice(RelativeHoleSites(x,1),RelativeHoleSites(x,2)),100)==Surface %Check if it has a hole
                        if Lattice(RelativeHoleSites(x,1),RelativeHoleSites(x,2))==Active || Lattice(RelativeHoleSites(x,1),RelativeHoleSites(x,2))==Surface  %Must be a AS or S that has no hole
                            DiffusionSiteIdx(end+1,:)=[RelativeHoleSites(x,1),RelativeHoleSites(x,2)];
                        end
                    end
                end
            end
        end
        %Pick a random diffusion site to pass the hole
        if size(DiffusionSiteIdx,1)>0 %If there's a place for the hole to diffuse to
            r=randi([1 size(DiffusionSiteIdx,1)],1,1); %Pick a random site to diffuse to
            Lattice(DiffusionSiteIdx(r,1),DiffusionSiteIdx(r,2))=100+Lattice(DiffusionSiteIdx(r,1),DiffusionSiteIdx(r,2)); %Give the carriers
            Lattice(HoleSiteIdx(kk,1),HoleSiteIdx(kk,2))=abs(100-(Lattice(HoleSiteIdx(kk,1),HoleSiteIdx(kk,2)))); %Take the holes from atom
    
            if isempty(HoleSiteIdx)
    
            else
                HoleSiteIdx(kk,:)=DiffusionSiteIdx(r,:); %Replace the new hole site with the old hole site
            end
        end
    end
end