function [Lattice,CarrierCount,EtchCount]=EtchingModel(k_1,k_2,k_3,Iterations,LatticeSize,DepletionThickness,EtchDirection,CircleThickness)



% Iterations=400; %Number of Iterations
% LatticeSize=300; %Heigth and Width
% DepletionThickness=12; %Depletion Thickness-1
% CircleThickness=0.5; %Thickness of the bulk circle
% EtchDirection=[1 2 3 4 5 6 7 8; 1 1 1 1 1 1 1 1];  % 1=TL 2=TR 3=BL 4=BR 5=TM 6=LM 7=RM 8=BM,
% 
% % %Variables
% k_1=0.5; %Rate of carriers appearing at AS
% k_2=0.2; %Rate of diffusion of carriers
% k_3=1; %Rate of etching

%Site Types
Etched=11;
Active=1;
Depleted=2;
Surface=10;
Bulk=0;

%Initialise the lattice
Lattice=zeros(LatticeSize,LatticeSize);
Lattice(1,:)=Depleted;

%Chooses a random surface atom to etch
%r=randi([2 size(Lattice,2)-1],1,1);
Lattice(1,LatticeSize/2)=Etched;

%Initialise Matricies
EtchedSiteIdx=[];
EtchedSiteIdx(end+1,:)=[1,LatticeSize/2];
HoleSiteIdx=[];
ActiveSiteIdx=[];
SurfaceSiteIdx=[];
DiffusionSiteIdx=[];
[row,col]=find(Lattice==Surface);
SurfaceSiteIdx=[SurfaceSiteIdx;[row(:),col(:)]];
InnerBulkSites=permn(-(DepletionThickness-1):1:(DepletionThickness-1),2); %Depletion thickness
NeighboringCheckRadius=permn((-1:1:1),2);
NeighboringCheckRadius(5,:)=[]; %Remove (0,0)
NeighboringCheckRadius((1:8),:)=NeighboringCheckRadius([1 3 6 8 2 4 5 7],:); %Rearrange
CarrierCount=[];
EtchCount=[];

%Recording
    % fname=sprintf('%g_%g_%g_%g_%g_%g_%g_%g',k_1,k_2,k_3,Iterations,LatticeSize,DepletionThickness,CircleThickness);
    % fullpath=fullfile('Runs',fname);
    % video=VideoWriter(fullpath, 'Uncompressed AVI');
    % figure(1);
    % set(gcf, 'Position', get(0, 'Screensize')); % set the figure into fullscreen
    % video.VideoCompressionMethod;
    % open(video);
for n=1:Iterations

%while Lattice(end-1,end/2)==0

    %Activate atoms around E
    [EtchedSiteIdx,NeighboringCheckRadius,Lattice,ActiveSiteIdx]=ActiveateAtoms(EtchedSiteIdx,NeighboringCheckRadius,Lattice,ActiveSiteIdx,Bulk,Depleted,Active);

    %Change the bulk site around active site to depleted (D)
    [ActiveSiteIdx,InnerBulkSites,Lattice]=BulkToDepleted(ActiveSiteIdx,InnerBulkSites,Lattice,Bulk,Depleted);

    %Check for bulk for a carrier to tunnel
    [ActiveSiteIdx,Lattice,Bulk,HoleSiteIdx,CarrierCount]=CarrierTunnel(ActiveSiteIdx,HoleSiteIdx,Lattice,k_1,Bulk,DepletionThickness,CircleThickness,CarrierCount);

    %For each AS or S with a hole, diffuse or not
    [HoleSiteIdx,DiffusionSiteIdx,Lattice]=Diffuse(HoleSiteIdx,DiffusionSiteIdx,Lattice,NeighboringCheckRadius,Active,Surface,k_2);

    %Etching dependant on k_3
    [HoleSiteIdx,Lattice,EtchedSiteIdx,ActiveSiteIdx,EtchCount]=Etch(HoleSiteIdx,Lattice,EtchedSiteIdx,ActiveSiteIdx,Etched,k_3,EtchDirection,NeighboringCheckRadius,EtchCount);

    %Check if the active atoms have become surface sites
    [ActiveSiteIdx,Lattice,SurfaceSiteIdx]=CreateSurface(ActiveSiteIdx,Lattice,SurfaceSiteIdx,Surface,Etched,NeighboringCheckRadius);

    %Remove the EtchedSiteIdx from the other Idx's
    [ActiveSiteIdx,EtchedSiteIdx,SurfaceSiteIdx,HoleSiteIdx]=RemoveEtchIdx(ActiveSiteIdx,EtchedSiteIdx,SurfaceSiteIdx,HoleSiteIdx);

       
      % if mod(n,10)==0
      % 
      %    Plotting(Lattice)
      %    txt=['# Iterations: ',num2str(n)];
      %    title(txt);
      %    writeVideo(video, getframe(gcf)); % execute just after refreshing the figure to grab the frame (within iteration loop at display event)
      % 
      % end

      if sum(Lattice(end-1,:))~=0
         break;
      end
end

%close(video); % release file (after iterations are completed)

% for i=1:LatticeSize
%     for ii=1:LatticeSize
%         if Lattice(i,ii)~=0
%             if Lattice(i,ii)==2
%                 Lattice(i,ii)=0;
%             else
%                 Lattice(i,ii)=1;
%             end
%         end
%     end
% end

%Fractal Dimension
% [F]=hausDim(Lattice);
% D(Counter)=F;
%Plotting(Lattice)
% title(sprintf('k_1 = %g k_2 = %g, k_3 = %g',k_1, k_2, k_3));
% delete(wb);


% filename = ['figure_' num2str(num) '.eps'];
% saveas(gcf, filename,'epsc')
% delete(wb);

