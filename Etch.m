function [HoleSiteIdx,Lattice,EtchedSiteIdx,ActiveSiteIdx,EtchCount]=Etch(HoleSiteIdx,Lattice,EtchedSiteIdx,ActiveSiteIdx,Etched,k_3,EtchDirection,NeighboringCheckRadius,EtchCount)
    EtchedHoleSiteIdx=[];
    counter=0;
    %For each carrier around an etched site
    for kk=1:size(EtchedSiteIdx,1)
    
        RelativeEtchedSites=NeighboringCheckRadius+EtchedSiteIdx(kk,:);
    
        if any(EtchDirection(1,:)==1)
            %Wrapping
            if RelativeEtchedSites(1,2)<1
                RelativeEtchedSites(1,2)=RelativeEtchedSites(1,2)+size(Lattice,2);
            elseif RelativeEtchedSites(1,2)>size(Lattice,2)
                RelativeEtchedSites(1,2)=RelativeEtchedSites(1,2)-size(Lattice,2);
            end
    
            %If the site has a carrier, etches and it etches in that direction
            if RelativeEtchedSites(1,1)>1 && RelativeEtchedSites(1,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(1,1),RelativeEtchedSites(1,2))==101 && k_3>rand && EtchDirection(2,1)>rand
                    Lattice(RelativeEtchedSites(1,1),RelativeEtchedSites(1,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(1,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(1,1),RelativeEtchedSites(1,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if any(EtchDirection(:)==2)
    
            if RelativeEtchedSites(2,2)<1
                RelativeEtchedSites(2,2)=RelativeEtchedSites(2,2)+size(Lattice,2);
            elseif RelativeEtchedSites(2,2)>size(Lattice,2)
                RelativeEtchedSites(2,2)=RelativeEtchedSites(2,2)-size(Lattice,2);
            end
    
            if RelativeEtchedSites(2,1)>1 && RelativeEtchedSites(2,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(2,1),RelativeEtchedSites(2,2))==101 && k_3>rand && EtchDirection(2,2)>rand
                    Lattice(RelativeEtchedSites(2,1),RelativeEtchedSites(2,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(2,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(2,1),RelativeEtchedSites(2,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if any(EtchDirection(:)==3)
    
            if RelativeEtchedSites(3,2)<1
                RelativeEtchedSites(3,2)=RelativeEtchedSites(3,2)+size(Lattice,2);
            elseif RelativeEtchedSites(3,2)>size(Lattice,2)
                RelativeEtchedSites(3,2)=RelativeEtchedSites(3,2)-size(Lattice,2);
            end
    
            if RelativeEtchedSites(3,1)>1 && RelativeEtchedSites(3,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(3,1),RelativeEtchedSites(3,2))==101 && k_3>rand && EtchDirection(2,3)>rand
                    Lattice(RelativeEtchedSites(3,1),RelativeEtchedSites(3,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(3,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(3,1),RelativeEtchedSites(3,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if any(EtchDirection(:)==4)
    
            if RelativeEtchedSites(4,2)<1
                RelativeEtchedSites(4,2)=RelativeEtchedSites(4,2)+size(Lattice,2);
            elseif RelativeEtchedSites(4,2)>size(Lattice,2)
                RelativeEtchedSites(4,2)=RelativeEtchedSites(4,2)-size(Lattice,2);
            end
    
            if RelativeEtchedSites(4,1)>1 && RelativeEtchedSites(4,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(4,1),RelativeEtchedSites(4,2))==101 && k_3>rand && EtchDirection(2,4)>rand
                    Lattice(RelativeEtchedSites(4,1),RelativeEtchedSites(4,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(4,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(4,1),RelativeEtchedSites(4,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if any(EtchDirection(:)==5)
    
            if RelativeEtchedSites(5,2)<1
                RelativeEtchedSites(5,2)=RelativeEtchedSites(5,2)+size(Lattice,2);
            elseif RelativeEtchedSites(5,2)>size(Lattice,2)
                RelativeEtchedSites(5,2)=RelativeEtchedSites(5,2)-size(Lattice,2);
            end
    
            if RelativeEtchedSites(5,1)>1 && RelativeEtchedSites(5,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(5,1),RelativeEtchedSites(5,2))==101 && k_3>rand && EtchDirection(2,5)>rand
                    Lattice(RelativeEtchedSites(5,1),RelativeEtchedSites(5,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(5,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(5,1),RelativeEtchedSites(5,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if any(EtchDirection(:)==6)
    
            if RelativeEtchedSites(6,2)<1
                RelativeEtchedSites(6,2)=RelativeEtchedSites(6,2)+size(Lattice,2);
            elseif RelativeEtchedSites(6,2)>size(Lattice,2)
                RelativeEtchedSites(6,2)=RelativeEtchedSites(6,2)-size(Lattice,2);
            end
    
            if RelativeEtchedSites(6,1)>1 && RelativeEtchedSites(6,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(6,1),RelativeEtchedSites(6,2))==101 && k_3>rand && EtchDirection(2,6)>rand
                    Lattice(RelativeEtchedSites(6,1),RelativeEtchedSites(6,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(6,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(6,1),RelativeEtchedSites(6,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if any(EtchDirection(:)==7)
    
            if RelativeEtchedSites(7,2)<1
                RelativeEtchedSites(7,2)=RelativeEtchedSites(7,2)+size(Lattice,2);
            elseif RelativeEtchedSites(7,2)>size(Lattice,2)
                RelativeEtchedSites(7,2)=RelativeEtchedSites(7,2)-size(Lattice,2);
            end
    
            if RelativeEtchedSites(7,1)>1 && RelativeEtchedSites(7,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(7,1),RelativeEtchedSites(7,2))==101 && k_3>rand && EtchDirection(2,7)>rand
                    Lattice(RelativeEtchedSites(7,1),RelativeEtchedSites(7,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(7,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(7,1),RelativeEtchedSites(7,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if any(EtchDirection(:)==8)
    
            if RelativeEtchedSites(8,2)<1
                RelativeEtchedSites(8,2)=RelativeEtchedSites(8,2)+size(Lattice,2);
            elseif RelativeEtchedSites(8,2)>size(Lattice,2)
                RelativeEtchedSites(8,2)=RelativeEtchedSites(8,2)-size(Lattice,2);
            end
    
            if RelativeEtchedSites(8,1)>1 && RelativeEtchedSites(8,1)<size(Lattice,1)  %Check if row is within bounds
                if Lattice(RelativeEtchedSites(8,1),RelativeEtchedSites(8,2))==101 && k_3>rand && EtchDirection(2,8)>rand
                    Lattice(RelativeEtchedSites(8,1),RelativeEtchedSites(8,2))=Etched;
                    EtchedSiteIdx(end+1,:)=RelativeEtchedSites(8,:);
                    EtchedHoleSiteIdx(end+1,:)=[RelativeEtchedSites(8,1),RelativeEtchedSites(8,2)];
                    counter=counter+1;
                end
            end
        end
    
    
        if size(EtchedHoleSiteIdx,1)~=0
            HoleSiteIdx(ismember(HoleSiteIdx,EtchedHoleSiteIdx,'rows'),:)=[];
            ActiveSiteIdx(ismember(ActiveSiteIdx,EtchedHoleSiteIdx,'rows'),:)=[];
        end
    end
    EtchCount(end+1)=counter;
end