% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

% load Case0_DL.mat
% Binv = normc(D);

load CS_Dict_SS.mat

s = svd(Binv);
% s = svd(D);

SingularSquare = s.^2;

Cumu_SingularSquare = cumsum(SingularSquare);

NPI = Cumu_SingularSquare./Cumu_SingularSquare(end);

% plot(NPI)

Nos = 1:numel(s);

figure; 
set(0,'defaulttextinterpreter','latex')
set(groot,'defaultAxesTickLabelInterpreter','latex'); 
subplot(221); semilogy(Nos, s,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([7 7], [10^-20 10^10], '--k', 'linewidth', 3)
xlim([0 20])
% yticks([10^-20, 10^-10, 10^0, 10^10])
% yticklabels({'$10^{-20}$','$10^{-10}$', '$10^{0}$', '$10^{10}$'})
% hAxes.TickLabelInterpreter = 'latex';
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
plot([7 7], [0.75 1.2], '--k', 'linewidth', 3)
xlim([0 20]); ylim([0.75 1.05])
ylabel('Normalized Power Index (NPI)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('Number of Sensors','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
title('(b)','fontsize',24,'fontweight','bold','FontName','Times New Roman')

ax2 = axes('Position',[.75 .63 .15 .15])
semilogy(Nos, NPI,'-o', 'linewidth', 3, 'MarkerSize',10,...
    'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on
plot([7 7], [0.75 1.2], '--k', 'linewidth', 3)
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([5 9]); ylim([0.999 1.001])
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)


%%
% From the algorithm that we followed, addresses that NPI value more than 0.999 is fine.
% It that is so, then sensor number 4 is sufficient for this compressive sensing framework.
% Maximum 6. let's try out

