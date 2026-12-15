% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all


load TuningLambda.mat LambdaArray AvgError



figure
set(0,'defaulttextinterpreter','latex')
set(groot,'defaultAxesTickLabelInterpreter','latex'); 
subplot(221)
loglog(LambdaArray, AvgError, '-s', 'linewidth', 3, 'MarkerSize',10, 'MarkerEdgeColor','k','MarkerFaceColor','r')
ylabel('Average Error ($\%$)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% ylabel('Average Error (%)')
xlabel('$\lambda$','fontsize',24,'fontweight','bold','FontName','Times New Roman');
ylim([1e-3 1e2])
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)

