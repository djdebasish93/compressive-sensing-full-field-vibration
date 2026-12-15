% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load VertDispResp.mat
% Displacement = VertDispResp;

% [M, V] = max(abs(VertDispResp), [], 2);    % FOR THE DL PAPER

[M, V] = max(abs(VertDispResp(1:12001, :)), [], 2);    % FOR THE CS PAPER

V_new = (V-1)/1000;


figure;
subplot(211); plot(M);
subplot(212); plot(V_new)


[M1, V1] = max(M)

LocationArray = 0:0.05:50;

MaxLocationWhole_ID = V(V1);

MaxLocationWhole = LocationArray(MaxLocationWhole_ID)

L=50;
mode1 = sin(pi*LocationArray/L);
mode2 = sin(2*pi*LocationArray/L);
mode3 = sin(3*pi*LocationArray/L);
mode4 = sin(4*pi*LocationArray/L);



figure;subplot(211);
plot(LocationArray, mode1);
hold on; plot(LocationArray, mode2);
hold on; plot(LocationArray, mode3);
hold on; plot(LocationArray, mode4);


mode1_maxloc = L/2;
mode2_maxloc = [L/4 3*L/4];
mode3_maxloc = [L/6 L/2 5*L/6];
mode4_maxloc = [L/8 3*L/8 5*L/8 7*L/8];


figure
subplot(311)
plot(LocationArray, mode1, 'b', 'linewidth', 3);
hold on; plot(LocationArray, mode2, 'g', 'linewidth', 3);
hold on; plot(LocationArray, mode3, 'c', 'linewidth', 3);
hold on; plot(LocationArray, mode4, 'm', 'linewidth', 3);
hold on; scatter(mode1_maxloc, zeros(1, numel(mode1_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','k');
hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','r','MarkerFaceColor','r');
hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
hold on; plot([mode1_maxloc(1) mode1_maxloc(1)], [0 1], '--b', 'linewidth', 2)
hold on; plot([mode2_maxloc(1) mode2_maxloc(1)], [0 1], '--g', 'linewidth', 2)
hold on; plot([mode2_maxloc(2) mode2_maxloc(2)], [0 -1], '--g', 'linewidth', 2)
hold on; plot([mode3_maxloc(1) mode3_maxloc(1)], [0 1], '--c', 'linewidth', 2)
hold on; plot([mode3_maxloc(2) mode3_maxloc(2)], [0 -1], '--c', 'linewidth', 2)
hold on; plot([mode3_maxloc(3) mode3_maxloc(3)], [0 1], '--c', 'linewidth', 2)
hold on; plot([mode4_maxloc(1) mode4_maxloc(1)], [0 1], '--m', 'linewidth', 2)
hold on; plot([mode4_maxloc(2) mode4_maxloc(2)], [0 -1], '--m', 'linewidth', 2)
hold on; plot([mode4_maxloc(3) mode4_maxloc(3)], [0 1], '--m', 'linewidth', 2)
hold on; plot([mode4_maxloc(4) mode4_maxloc(4)], [0 -1], '--m', 'linewidth', 2)
hold on; scatter(mode2_maxloc, zeros(1, numel(mode2_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','k');
hold on; scatter(mode3_maxloc, zeros(1, numel(mode3_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','k');
scatter(mode4_maxloc, zeros(1, numel(mode4_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','k');

% hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
% hold on; scatter(mode1_maxloc, zeros(1, numel(mode1_maxloc)), 100, 'd', 'MarkerEdgeColor','b','MarkerFaceColor','b');
% hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','r','MarkerFaceColor','r');
% hold on; plot([mode1_maxloc(1) mode1_maxloc(1)], [0 1], '--b', 'linewidth', 3)
% hold on
% plot(LocationArray, mode2, 'b', 'linewidth', 3);
% hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
% hold on; scatter(mode2_maxloc, zeros(1, numel(mode2_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g');
% hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','k','MarkerFaceColor','r');
% hold on; plot([mode2_maxloc(1) mode2_maxloc(1)], [0 1], '--b', 'linewidth', 3)
% hold on; plot([mode2_maxloc(2) mode2_maxloc(2)], [0 -1], '--b', 'linewidth', 3)
% hold on
% plot(LocationArray, mode3, 'b', 'linewidth', 3);
% hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
% hold on; scatter(mode3_maxloc, zeros(1, numel(mode3_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g');
% hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','k','MarkerFaceColor','r');
% hold on; plot([mode3_maxloc(1) mode3_maxloc(1)], [0 1], '--b', 'linewidth', 3)
% hold on; plot([mode3_maxloc(2) mode3_maxloc(2)], [0 -1], '--b', 'linewidth', 3)
% hold on; plot([mode3_maxloc(3) mode3_maxloc(3)], [0 1], '--b', 'linewidth', 3)
% hold on
% scatter(mode4_maxloc, zeros(1, numel(mode4_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g');
% hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','k','MarkerFaceColor','r');
% hold on; plot(LocationArray, mode4, 'b', 'linewidth', 3);
% hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
% hold on; plot([mode4_maxloc(1) mode4_maxloc(1)], [0 1], '--b', 'linewidth', 3)
% hold on; plot([mode4_maxloc(2) mode4_maxloc(2)], [0 -1], '--b', 'linewidth', 3)
% hold on; plot([mode4_maxloc(3) mode4_maxloc(3)], [0 1], '--b', 'linewidth', 3)
% hold on; plot([mode4_maxloc(4) mode4_maxloc(4)], [0 -1], '--b', 'linewidth', 3)
ylim([-1.25 1.25])

xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% title('(d) Mode 4','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Mode 1', 'Mode 2', 'Mode 3', 'Mode 4', 'Maximum Modal Responses', 'Maximum Displacement Response'},'Interpreter','latex',...
     'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 
 
%  return


figure; 
subplot(341); 
plot(LocationArray, mode1, 'b', 'linewidth', 3);
hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
hold on; scatter(mode1_maxloc, zeros(1, numel(mode1_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g');
hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on; plot([mode1_maxloc(1) mode1_maxloc(1)], [0 1], '--b', 'linewidth', 3)
ylim([-1.1 1.1])
yticks([-1, -0.5, 0, 0.5, 1])
yticklabels({'$-1$', '$-0.5$', '$0$', '$0.5$', '$1$'})
xlim([0 50])
xticks([0 25 50])
xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(a) Mode 1','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)


subplot(342); 
plot(LocationArray, mode2, 'b', 'linewidth', 3);
hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
hold on; scatter(mode2_maxloc, zeros(1, numel(mode2_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g');
hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on; plot([mode2_maxloc(1) mode2_maxloc(1)], [0 1], '--b', 'linewidth', 3)
hold on; plot([mode2_maxloc(2) mode2_maxloc(2)], [0 -1], '--b', 'linewidth', 3)
ylim([-1.1 1.1])
set(gca,'yticklabel',{[]})
xlim([0 50])
xticks([0 25 50])
xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
% xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(b) Mode 2','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)


subplot(343); 
plot(LocationArray, mode3, 'b', 'linewidth', 3);
hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
hold on; scatter(mode3_maxloc, zeros(1, numel(mode3_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g');
hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on; plot([mode3_maxloc(1) mode3_maxloc(1)], [0 1], '--b', 'linewidth', 3)
hold on; plot([mode3_maxloc(2) mode3_maxloc(2)], [0 -1], '--b', 'linewidth', 3)
hold on; plot([mode3_maxloc(3) mode3_maxloc(3)], [0 1], '--b', 'linewidth', 3)
ylim([-1.1 1.1])
set(gca,'yticklabel',{[]})
xlim([0 50])
xticks([0 25 50])
xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(c) Mode 3','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)

subplot(344); 
scatter(mode4_maxloc, zeros(1, numel(mode4_maxloc)), 100, 'd', 'MarkerEdgeColor','k','MarkerFaceColor','g');
hold on; scatter(MaxLocationWhole, 0, 100, 'c', 'MarkerEdgeColor','k','MarkerFaceColor','r');
hold on; plot(LocationArray, mode4, 'b', 'linewidth', 3);
hold on; plot([0 L], [0 0], 'k', 'linewidth', 2);
hold on; plot([mode4_maxloc(1) mode4_maxloc(1)], [0 1], '--b', 'linewidth', 3)
hold on; plot([mode4_maxloc(2) mode4_maxloc(2)], [0 -1], '--b', 'linewidth', 3)
hold on; plot([mode4_maxloc(3) mode4_maxloc(3)], [0 1], '--b', 'linewidth', 3)
hold on; plot([mode4_maxloc(4) mode4_maxloc(4)], [0 -1], '--b', 'linewidth', 3)
ylim([-1.1 1.1])
set(gca,'yticklabel',{[]})
xlim([0 50])
xticks([0 25 50])
xlabel('Location from left end (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
title('(d) Mode 4','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'off','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
legend({'Maximum Modal Response', 'Maximum Displacement Response'},'Interpreter','latex',...
     'Location','northeast','Orientation', 'horizontal','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
 

