% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% load VertDispResp_noise.mat
% load VertDispRespCracked.mat
% load VertDispResp.mat

load VertDispRespDamaged.mat
Input = VertDispRespDamaged;

% for this beam first few omega's are 5.8909  23.5629 53.0164 94.2513 147.2677 rad/sec
Real_omega=[5.8909  23.5629 53.0164 94.2513 147.2677];

% L=50; % total length of the beam is 10 m
mb=7860;        %density of material(steel) in kg/m^3
% ( Considering the simplest case that the whole beam is having the same area and same material)
width=0.5; % in m
height=1; % in m

I=1/12*width*height^3;         %moment of inertia in m^4
Ar=width*height;                             %area in m^2
E=2.1*10^11;                %young's modulus in N/m^2

Real_beta=sqrt(sqrt(mb*Ar/E/I)*Real_omega)

%%

L=50; % total length of the beam is 10 m
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter
SpatialFunction=0:h:L;
SpatialFunction2=SpatialFunction(1:end);
% SpatialFunction2=SpatialFunction;

SpatialFreq_Low=0.001; 
SpatialFreq_High=0.35;   % selected from the range of beta parameter
% n=1000;
% SpatialFreq_Array=linspace(SpatialFreq_Low, SpatialFreq_High, n);

SpatialFreq_ArrayFull = SpatialFreq_Low:0.001:SpatialFreq_High;


% SparseCoeffLocation = [60:76, 100:120, 220:230];

% SpatialFreq_Array = SpatialFreq_ArrayFull(SparseCoeffLocation);

SpatialFreq_Array=SpatialFreq_ArrayFull;

Binv_pre=kron(SpatialFunction2', SpatialFreq_Array);
Binv=[sin(Binv_pre), cos(Binv_pre), sinh(Binv_pre),  cosh(Binv_pre)] ;

% SpatialFunctionNormalized = (0:h:L)/L;
% 
% 
% CrackLocation = (h/2:h:L)/L;
% 
% SpatialFreq_WithCrack = kron(CrackLocation, SpatialFreq_Array);
% SpatialFreq_WithCrackBasis = kron(ones(numel(SpatialFunctionNormalized),1), SpatialFreq_WithCrack);
% 
% 
% HeavisideFunction = tril(ones(Nel+1), -1);
% HeavisideFunction = HeavisideFunction(:, 1:end-1);
% HeavisideFunction = kron(HeavisideFunction, ones(1, numel(SpatialFreq_Array)));
% 
% 
% 
% SpatialFunc = kron(SpatialFunctionNormalized', SpatialFreq_Array);
% SpatialFuncBasis = repmat(SpatialFunc, 1, numel(CrackLocation));    
% 
% SpatialBasisCrackPart = SpatialFuncBasis-SpatialFreq_WithCrackBasis;
% 
% BasisSet1 = sin(SpatialBasisCrackPart).*HeavisideFunction;
% BasisSet2 = sinh(SpatialBasisCrackPart).*HeavisideFunction;
% 
% 
% BasisSet3 = sin(SpatialFunc);
% BasisSet4 = sinh(SpatialFunc);

% Binv = [BasisSet1, BasisSet2, BasisSet3, BasisSet4];

Binv = normc(Binv);

%%

SensorNo=10;


% SensorSpacing=25;
% q=1:9:(Nel-1)

% StartFrom=ceil(((Nel-2)-floor((Nel-2)/SensorSpacing)*SensorSpacing)/2)+1;
% q=StartFrom:SensorSpacing:(Nel-1);


% q=randperm(Nel-1)+1;
% % q=[85   169   253   337   421   505   589   673   757   841   925 999];
% 
% q_extra = 


%% trying to sample properly near the damaged locations

K=SensorNo;

%% random sensing
% q_indam = randperm(60)+450;
% q_indam_select = q_indam(1:5);
% 
% q_outdam_array = [10:450, 510:990];
% randIdcs = randperm(length(q_outdam_array), K);
% q_outdam_select = q_outdam_array(randIdcs);
% % q_outdam_select = q_outdam(1:K);

%% latin hypercube sampling

q_outdam_select = floor(lhsdesign(10,1)*1000);

q_indam_select = floor(lhsdesign(3,1)*60+450);


%%

q = [q_indam_select; q_outdam_select]';

T_sense=SpatialFunction(q);

q_select=[1, q, Nel+1];

 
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

Scaling = 10^8;

WorkingWith=Input(4000, 1:end)*Scaling;

%%
% % load VertDispResp_Vanilla.mat
% load VertDispResp_Vanilla_Random.mat

% Reconstructed=zeros(size(VertDispResp));

% WorkingWith=VertAccResp(2000, 1:end)*10^8;
% WorkingWith=VertDispRespCracked(2000, 1:end)*Scaling;

% WorkingWith=VertDispResp(2000, 1:end)*10^8;
% WorkingWith=VertDispResp_noise(2000, 1:end)*10^8;
% WorkingWith=VertDispResp_noise(4000, 1:end)*10^8;

% WorkingWith=VertDispResp_noise(200, 1:end);

 %taking random time measurements
% y=(WorkingWith(q(1:K)))';

y=(WorkingWith(q_select))';

% Y_sense=WorkingWith( q(1:K));

Y_sense=WorkingWith( q);

% y_pre=x(q(1:K));

% y_mean=mean(y_pre);
% y_std=std(y_pre);
% 
% y=(y_pre-y_mean)/y_std;





figure(1); stem(q_select, y); hold on; plot([0 1001], [0 0]); hold on; plot(WorkingWith)
% figure; plot(WorkingWith)

% lambda=0.08; 

lambda=0.001; 

% lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
% lambda=3; 

rel_tol=0.01;     % study the variation in lambda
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
subplot(2,2,1); plot(SpatialFunction, WorkingWith/Scaling , 'b', 'LineWidth', 2); hold on; scatter(T_sense, Y_sense/Scaling, 100, 'filled' , 'k'); hold on; plot(SpatialFunction, xprec/Scaling ,'--r', 'LineWidth', 2); 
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



