% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% Physics based Dictionary

% L=50; % total length of the beam is 10 m
% Nel=1000; % say the number of elements in the finite element modelling
% h=L/Nel;        %length of each element in meter
% SpatialFunction=0:h:L;
% SpatialFunction2=SpatialFunction(1:end);
% % SpatialFunction2=SpatialFunction;
% 
% SpatialFreq_Low=0.001; 
% SpatialFreq_High=0.3;   % selected from the range of beta parameter
% % n=1000;
% % SpatialFreq_Array=linspace(SpatialFreq_Low, SpatialFreq_High, n);
% 
% SpatialFreq_Array=SpatialFreq_Low:0.001:SpatialFreq_High;
% 
% Binv_pre=kron(SpatialFunction2', SpatialFreq_Array);
% % Binv=sin(2*pi*Binv_pre);
% Binv_pre2=sin(Binv_pre);
% 
% Binv = normc(Binv_pre2);


%% I know it won't work (but still trying)

L = 50;
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter
SpatialFunction=0:h:L;

for i=1:20
    Binv_pre(:,i) = (SpatialFunction').^i;
end

Binv = normc(Binv_pre);






%% Singular value decomposition

s = svd(Binv);
% s = svd(D);

SingularSquare = s.^2;

Cumu_SingularSquare = cumsum(SingularSquare);

NPI = Cumu_SingularSquare./Cumu_SingularSquare(end);

% plot(NPI)

Nos = 1:numel(s);

figure; 
subplot(221); semilogy(Nos, s,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([6 6], [10^-15 10^5], '--k', 'linewidth', 3)
xlim([0 30])
ylabel('Singular Value (\sigma)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('Number of Sensors','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
title('(a)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% 
% plot(x,y,'-s','MarkerSize',10,...
%     'MarkerEdgeColor','red',...
%     'MarkerFaceColor',[1 .6 .6])

subplot(222); semilogy(Nos, NPI,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([6 6], [0.75 1.05], '--k', 'linewidth', 3)
xlim([0 30]); ylim([0.75 1.05])
ylabel('Normalized Power Index (NPI)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('Number of Sensors','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
title('(b)','fontsize',24,'fontweight','bold','FontName','Times New Roman')

ax2 = axes('Position',[.73 .63 .15 .15])
semilogy(Nos, NPI,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([6 6], [0.75 1.05], '--k', 'linewidth', 3)
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([3 8]); ylim([0.999 1.001])
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
