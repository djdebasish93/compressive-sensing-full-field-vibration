% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

% load('ExptDLTraining.mat')
load('ExptCantilever_CS_Dict2021.mat');

% D_new = D(1:556, :);
% Binv = normc(D_new);

D_new = BinvX(1:556, :);

% Binv = Binvx(1:556, :);

s = svd(Binv);
% s = svd(D_new);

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
ylabel('Singular Value ($\sigma$)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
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
xlim([0 30]); ylim([0.85 1.05])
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
xlim([4 8]); ylim([0.999 1.001])
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)


% ax2 = axes('Position',[.7 .7 .2 .2])
% semilogy(Nos, NPI,'-o', 'linewidth', 3, 'MarkerSize',10,...
%     'MarkerEdgeColor','k','MarkerFaceColor','r');
% set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
% xlim([5 20]); ylim([0.999 1.001])
% set(gca,'FontSize',20,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
