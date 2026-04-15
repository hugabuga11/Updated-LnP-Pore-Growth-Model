function [ActiveSiteIdx,Lattice,Bulk,HoleSiteIdx,CarrierCount]=CarrierTunnel(ActiveSiteIdx,HoleSiteIdx,Lattice,k_1,Bulk,DepletionThickness,CircleThickness,CarrierCount)
    counter=0;
    %For each active site 
    for kk=1:size(ActiveSiteIdx,1)
        if floor(Lattice(ActiveSiteIdx(kk,1),ActiveSiteIdx(kk,2))/100)==0 %Check if the atom can recieve a hole
            if k_1>rand %Hole tunneling from bulk
                
                %Check in a circle
                xx=ActiveSiteIdx(kk,1)-(DepletionThickness+1):ActiveSiteIdx(kk,1)+(DepletionThickness+1); %Define the xx
                yy=ActiveSiteIdx(kk,2)-(DepletionThickness+1):ActiveSiteIdx(kk,2)+(DepletionThickness+1); %Define the yy
                [XX,YY]=meshgrid(xx,yy); %Create 2D matrix XX and YY to specify the xx and yy coordinates in each pixel
                RR=sqrt((ActiveSiteIdx(kk,1)-XX).^2+(ActiveSiteIdx(kk,2)-YY).^2); %Find distance of each pixle to the center
                Mask=abs(RR-(DepletionThickness+1))<CircleThickness; %Create a mask of the values within a certain range
                XPerim=XX(Mask); %Apply mask to x values
                YPerim=YY(Mask); %Apply mask to y values
                RelativeBulkSites=[XPerim(:) YPerim(:)]; %Put x and y values that make the circle together
                RelativeBulkSites=RelativeBulkSites(RelativeBulkSites(:,1) > 0, :); %Remove anything 0 and below
                RelativeBulkSites=RelativeBulkSites(RelativeBulkSites(:,1) < size(Lattice,1), :); %Remove anything out of bounds and below

                %Wrapping
                for i=1:size(RelativeBulkSites,1) 
                    if RelativeBulkSites(i,2)<1
                       RelativeBulkSites(i,2)=RelativeBulkSites(i,2)+size(Lattice,2);
                    elseif RelativeBulkSites(i,2)>size(Lattice,2)
                        RelativeBulkSites(i,2)=RelativeBulkSites(i,2)-size(Lattice,2);
                    end
                end
                
                %For each site on the circle check if it's bulk, if yes then give the atom a carrier 
                for x=1:size(RelativeBulkSites,1)
                    if Lattice(RelativeBulkSites(x,1),RelativeBulkSites(x,2))==Bulk %Check if that cell is B
                        Lattice(ActiveSiteIdx(kk,1),ActiveSiteIdx(kk,2))=100+Lattice(ActiveSiteIdx(kk,1),ActiveSiteIdx(kk,2)); %Give a hole to the atom
                        HoleSiteIdx(end+1,:)=[ActiveSiteIdx(kk,1),ActiveSiteIdx(kk,2)];
                        counter=counter+1;
                        break;
                    end
                end
               
            end
        end
    end
    CarrierCount(end+1)=counter;
end