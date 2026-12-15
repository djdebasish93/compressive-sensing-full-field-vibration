% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear all; close all


%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% load VertDispResp_noise.mat

% load VertDispRespFF2.mat
% % load VertAccResp.mat
% Input = VertDispResp;

load('ExptDataReadyForCSDL.mat')
Input = [EdgeHistoryPhysicalUnit; zeros(1, size(EdgeHistoryPhysicalUnit, 2))]';


%% Just fathoming the range of beta
% for this beam first few omega's are 5.8909  23.5629 53.0164 94.2513 147.2677 rad/sec
% Real_omega=[13.3535, 36.8096, 72.1616, 119.2868, 178.1939];

f_real = [2.3610   14.7971   41.4365]; % ( in Hz)
Real_omega = f_real*2*pi;

% L=50; % total length of the beam is 10 m
mb=0.098;        %density of material(aluminum) in lb/ in^3
% ( Considering the simplest case that the whole beam is having the same area and same material)
width=2; % in m
height=0.035; % in m

I=1/12*width*height^3;         %moment of inertia in in^4
Ar=width*height;                             %area in in^2
E=10*10^6*32.2*12;                %young's modulus in lb/ in^2

Real_beta=sqrt(sqrt(mb*Ar/E/I)*Real_omega)

%%

% L=50; % total length of the beam is 10 m
% Nel=1000; % say the number of elements in the finite element modelling
% h=L/Nel;        %length of each element in meter
% SpatialFunction=0:h:L;
% SpatialFunction2=SpatialFunction(1:end);

SpatialFunction = [BeamLocMeasured', 0];


% SpatialFunction2=SpatialFunction;

SpatialFreq_Low=0.001; 
SpatialFreq_High=0.35;   % selected from the range of beta parameter
% n=1000;
% SpatialFreq_Array=linspace(SpatialFreq_Low, SpatialFreq_High, n);

SpatialFreq_Array=SpatialFreq_Low:0.001:SpatialFreq_High;

Binv_pre=kron(SpatialFunction', SpatialFreq_Array);
% Binv=sin(2*pi*Binv_pre);
Binv1=sin(Binv_pre);
Binv2=cos(Binv_pre);
Binv3=sinh(Binv_pre);
Binv4=cosh(Binv_pre);

BinvX=[Binv1, Binv2, Binv3, Binv4];
Binv=normc(BinvX);

% Binv=[Binv1, Binv2];

% SensorNo=999;

SensorNo=10;



% SensorSpacing=25;
% q=1:9:(Nel-1)

% StartFrom=ceil(((Nel-2)-floor((Nel-2)/SensorSpacing)*SensorSpacing)/2)+1;
% q=StartFrom:SensorSpacing:(Nel-1);


% q=randperm(Nel-1)+1;
% q=[85   169   253   337   421   505   589   673   757   841   925 999];
q = randperm(640);

K=SensorNo;

T_sense=SpatialFunction(q(1:K));

% q_select=[1, q(1:K), Nel+1];
q_select = [q(1:K), size(EdgeHistoryPhysicalUnit,1)+1];

 
%Number of random observations to take
% K=256;
% K=25;
% K=numel(q);

% SpatialFunction2_K=SpatialFunction2(q(1:K));

% A_pre=kron(SpatialFunction2_K', SpatialFreq_Array);
% A=sin(2*pi*A_pre);

%creating measurement matrix
% A=Binv(q(1:K),:);
A=Binv(q_select,:);


%%
% % load VertDispResp_Vanilla.mat
% load VertDispResp_Vanilla_Random.mat

% Reconstructed=zeros(size(VertDispResp));

% WorkingWith=VertAccResp(2000, 1:end)*10^8;

Scale=10^2;

WorkingWith=Input(7000, 1:end)*Scale;

% WorkingWith=VertDispResp_noise(2000, 1:end)*10^8;
% WorkingWith=VertDispResp_noise(4000, 1:end)*10^8;

% WorkingWith=VertDispResp_noise(200, 1:end);

 %taking random time measurements
% y=(WorkingWith(q(1:K)))';

y=(WorkingWith(q_select))';

Y_sense=WorkingWith( q(1:K));

% y_pre=x(q(1:K));

% y_mean=mean(y_pre);
% y_std=std(y_pre);
% 
% y=(y_pre-y_mean)/y_std;





figure(1); stem(q_select, y); hold on; plot([0 1001], [0 0]); hold on; plot(WorkingWith)
% figure; plot(WorkingWith)

% lambda=0.08; 

lambda=0.001; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
% lambda=3; 

rel_tol=0.01;     % study the variation in lambda
% rel_tol=0.1;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);



% [x_original, status_original]=l1_ls(Binv, WorkingWith', lambda, rel_tol);

figure
stem(xp); %hold on; plot(x_original)


%recovered signal in time domain
xprec=real(Binv*xp);
% xprec_pre=real(Binv*xp);

% xprec=xprec_pre*y_std+y_mean;

figure
plot(WorkingWith);
hold on
plot(xprec)

figure(5)
subplot(2,2,1); plot(SpatialFunction, WorkingWith/Scale , 'b', 'LineWidth', 2); hold on; scatter(T_sense, Y_sense/Scale, 100, 'filled' , 'k'); hold on; plot(SpatialFunction, xprec/Scale ,'--r', 'LineWidth', 2); 
set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 ); xlim([0 50])
% xlabel('Distance from Left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Displacement at 2 sec (m)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
legend({'Original', 'Random Sampled', 'Reconstructed'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
title('(a) Reconstruction using random sampling', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')

subplot(222); stem(xp ,'b', 'LineWidth', 1); 
% xlim([-1 301])
% xlabel('Basis','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(b) Sparse Solution', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
 
 %%
%  
%  % % load VertDispResp_Vanilla.mat
% % load VertDispResp_Vanilla_Random.mat
% 
% % Reconstructed=zeros(size(VertDispResp));
% 
% % WorkingWith=VertDispResp(2000, 1:end)*10^8;
% WorkingWith=VertDispResp_noise(4000, 1:end)*10^8;
% % WorkingWith=VertDispResp_noise(4000, 1:end)*10^8;
% 
% % WorkingWith=VertDispResp_noise(200, 1:end);
% 
%  %taking random time measurements
% % y=(WorkingWith(q(1:K)))';
% 
% y=(WorkingWith(q_select))';
% 
% Y_sense=WorkingWith( q(1:K));
% 
% % y_pre=x(q(1:K));
% 
% % y_mean=mean(y_pre);
% % y_std=std(y_pre);
% % 
% % y=(y_pre-y_mean)/y_std;
% 
% 
% 
% 
% 
% % figure; plot(y);
% % figure; plot(WorkingWith)
% 
% lambda=0.08; 
% % lambda=100; 
% 
% 
% rel_tol=0.01;     % study the variation in lambda
% [xp, status]=l1_ls(A, y, lambda, rel_tol);
% 
% 
% 
% % [x_original, status_original]=l1_ls(Binv, WorkingWith', lambda, rel_tol);
% 
% % figure
% % stem(xp); %hold on; plot(x_original)
% 
% 
% %recovered signal in time domain
% xprec=real(Binv*xp);
% % xprec_pre=real(Binv*xp);
% 
% % xprec=xprec_pre*y_std+y_mean;
% 
% % figure
% % plot(WorkingWith);
% % hold on
% % plot(xprec)
% 
% figure(5)
% subplot(2,2,3); plot(SpatialFunction, WorkingWith/10^8 , 'b', 'LineWidth', 2); hold on; scatter(T_sense, Y_sense/10^8, 100, 'filled' , 'k'); hold on; plot(SpatialFunction, xprec/10^8 ,'--r', 'LineWidth', 2); 
% set(gca, 'Box', 'on' , 'TickDir' , 'in' ,'TickLength'  , [.015 .015] , 'XMinorTick' , 'off' ,'YMinorTick', 'off', 'XGrid' , 'on' ,'YGrid', 'on', 'LineWidth' , 2 ); xlim([0 50])
% xlabel('Distance from Left (m)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Displacement at 4 sec (m)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % legend({'Original', 'Random Sampled', 'Reconstructed'},'Location','southeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
% % title('(a) Reconstruction using random sampling', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(224); stem(xp ,'b', 'LineWidth', 1); 
% xlim([-1 301])
% xlabel('Basis','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% %  title('(b) Sparse Solution', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
