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
% Input = VertDispResp;

load('ExptDataReadyForCSDL.mat')
Input = [EdgeHistoryPhysicalUnit; zeros(1, size(EdgeHistoryPhysicalUnit, 2))]';

%%  Just fathoming the range of beta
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
% % SpatialFunction2=SpatialFunction;

SpatialFunction = [BeamLocMeasured', 0];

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

Scale=10^2; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

WorkingWithAll=Input(:, 1:end)*Scale;
y_All=WorkingWithAll(:, q_select);
Y_sense_All=WorkingWithAll(:, q(1:K));

% for i=1:3000
for i=1:size(Input,1)



% WorkingWith=VertDispResp(i, 1:end)*Scale;



% y=(WorkingWith(q_select))';

y=y_All(i,:)';


% Y_sense=WorkingWith( q(1:K));


% lambda=0.08; 

lambda=0.001; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
% lambda=15; 

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);



% [x_original, status_original]=l1_ls(Binv, WorkingWith', lambda, rel_tol);

% figure
% stem(xp); %hold on; plot(x_original)


%recovered signal in time domain
xprec=real(Binv*xp);
% xprec_pre=real(Binv*xp);
% xprec=xprec_pre*y_std+y_mean;


X_Reconstructed(i,:)=xprec';
i




% figure(5)
% clf
% % subplot(2,2,1); 
% h1=plot(SpatialFunction, WorkingWith/Scale , 'b', 'LineWidth', 2); hold on;    % exact function
% scatter(T_sense, Y_sense/Scale, 100, 'filled' , 'k'); hold on;
% h2=plot(SpatialFunction, xprec/Scale ,'--r', 'LineWidth', 2);    % estimated values
% hold on
% % pause
% % delete(h1);
% % delete(h2)



% clearvars WorkingWith y Y_sense xp xprec
end

% save ReconstructedSS.mat X_Reconstructed q_select
save Reconstructed_CS_Expt.mat X_Reconstructed q_select SpatialFunction T_sense Y_sense_All

