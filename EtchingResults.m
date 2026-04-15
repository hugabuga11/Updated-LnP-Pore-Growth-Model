k_1=0.1;
k_2=0.1;
k_3=0.9;
Iterations=220;
LatticeSize=100;
DepletionThickness=7;
CircleThickness=0.5; %Thickness of the bulk circle
EtchDirection=[1 2 3 4 5 6 7 8; 1 1 1 1 1 1 1 1];  % 1=TL 2=TR 3=BL 4=BR 5=TM 6=LM 7=RM 8=BM

[Lattice,CarrierCount,EtchCount]=EtchingModel(k_1,k_2,k_3,Iterations,LatticeSize,DepletionThickness,EtchDirection,CircleThickness);

            % figure(x)
            % subplot(5,5,counter)
            % plot(1:length(CarrierCount),CarrierCount);
            % hold on;
            % xlabel=('Time step');
            % ylabel=('No. of Carriers');
            % [t,s]=title(sprintf('k_2 = %g, k_3 = %g', k_2(y), k_3(z)), sprintf('CarrierCount-EtchCount = %g',sum(CarrierCount)-sum(EtchCount)));
            % hold off;
            % print(gcf, sprintf('CurrentPlot_%d.eps', x), '-depsc');
            % 
            % figure(5+x)
            % subplot(5,5,counter)
            % plot(1:length(CarrierCount),CarrierCount-EtchCount)
            % hold on;
            % xlabel=('Time step');
            % ylabel=('Difference in Carriers and Etch');
            % hold off;
            % print(gcf, sprintf('DifferencePlot_%d.eps', x), '-depsc');

            Plotting(Lattice);