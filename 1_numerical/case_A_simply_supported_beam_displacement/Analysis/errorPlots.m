% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all



%working on first 20 temporal points

% NoisePerc = [0,1,2,4,6,8,10];
% AvgErr = [0.0012, 0.0016, 0.0034, 0.0078, 0.0181, 0.0326, 0.0617]


%  working with all the points 2001:12000

NoisePerc = [0,1,2,5,8];
AvgErr = [0.0011, 0.0102, 0.0379, 0.2607, 0.8026];


figure; 
subplot(221); plot(NoisePerc, AvgErr,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','k');
hold on
% plot([6 6], [10^-15 10^5], '--k', 'linewidth', 3)
xlim([-1 9])
ylim([0 1])
xlabel('Measurement noise in sensors (in \%)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
ylabel('Average full-field response estimation error (in \%)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% title('(a)','fontsize',24,'fontweight','bold','FontName','Times New Roman')