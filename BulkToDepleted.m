function [ActiveSiteIdx,InnerBulkSites,Lattice]=BulkToDepleted(ActiveSiteIdx,InnerBulkSites,Lattice,Bulk,Depleted)
    %Check around each active site
    for kk=1:size(ActiveSiteIdx,1)
        RelativeInnerBulkSites=InnerBulkSites+ActiveSiteIdx(kk,:); %Index relative to AS
        RelativeInnerBulkSites=RelativeInnerBulkSites(RelativeInnerBulkSites(:,1) > 0, :); %Remove anything 0 and below
        RelativeInnerBulkSites=RelativeInnerBulkSites(RelativeInnerBulkSites(:,1) < size(Lattice,1), :); %Remove anything out of bounds and below
        
        %Wrapping
        for i=1:size(RelativeInnerBulkSites,1)
            if RelativeInnerBulkSites(i,2)<1
                RelativeInnerBulkSites(i,2)=RelativeInnerBulkSites(i,2)+size(Lattice,2);
            elseif RelativeInnerBulkSites(i,2)>size(Lattice,2)
                RelativeInnerBulkSites(i,2)=RelativeInnerBulkSites(i,2)-size(Lattice,2);
            end
        end
    
        %If a site is bulk set to depleted
        for x=1:size(RelativeInnerBulkSites,1)
            if Lattice(RelativeInnerBulkSites(x,1),RelativeInnerBulkSites(x,2))==Bulk %Check if that cell is B
                Lattice(RelativeInnerBulkSites(x,1),RelativeInnerBulkSites(x,2))=Depleted; %Set it to be D
            end
        end
    end
end
