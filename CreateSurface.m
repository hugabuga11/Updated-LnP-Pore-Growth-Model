function [ActiveSiteIdx,Lattice,SurfaceSiteIdx]=CreateSurface(ActiveSiteIdx,Lattice,SurfaceSiteIdx,Surface,Etched,NeighboringCheckRadius)
    %For each active site 
    for kk=1:size(ActiveSiteIdx,1)
        AdjacentEtched=0;
        RelativeActiveSites=NeighboringCheckRadius+ActiveSiteIdx(kk,:);
        for x=1:size(RelativeActiveSites,1)
            
            %Wrapping
            if RelativeActiveSites(x,2)<1
                RelativeActiveSites(x,2)=RelativeActiveSites(x,2)+size(Lattice,2);
            elseif RelativeActiveSites(x,2)>size(Lattice,2)
                RelativeActiveSites(x,2)=RelativeActiveSites(x,2)-size(Lattice,2);
            end

            if RelativeActiveSites(x,1)>1 && RelativeActiveSites(x,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeActiveSites(x,1),RelativeActiveSites(x,2))==Etched
                    AdjacentEtched=AdjacentEtched+1;
                end
            end
        end
        
    
        if AdjacentEtched>2
            Lattice(ActiveSiteIdx(kk,1),ActiveSiteIdx(kk,2))=Surface+(100*floor(Lattice(ActiveSiteIdx(kk,1),ActiveSiteIdx(kk,2))/100)); %Make it into a surface atom and preserve the amount of holes it has
            SurfaceSiteIdx(end+1,:)=[ActiveSiteIdx(kk,1),ActiveSiteIdx(kk,2)];
        end
    end
end