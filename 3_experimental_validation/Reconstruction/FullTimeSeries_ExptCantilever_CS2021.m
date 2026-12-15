% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% load VertDispResp_noise.mat

% load VertDispRespFF2.mat
% Input = VertDispResp;

AcceptablePixels = 1:556;

load('ExptDataReadyForCSDL.mat')
% Input = EdgeHistoryPhysicalUnit';
Input_old = [EdgeHistoryPhysicalUnit; zeros(1, size(EdgeHistoryPhysicalUnit, 2))]';

Input = Input_old(:, AcceptablePixels);

%% Dictionary

SpatialFunction_old = [BeamLocMeasured', 0];
SpatialFunction = SpatialFunction_old(AcceptablePixels);

load('ExptCantilever_CS_Dict2021.mat')

D_new = BinvX(AcceptablePixels, :);
Binv = normc(D_new);
SensorNo=6;

seed = 10;
rng(seed);
LHS = lhsdesign(SensorNo, 1);
SensorLocIndex = floor(LHS*491)+10;

Used_q = SensorLocIndex';
T_sense=SpatialFunction(Used_q);
q_select=[ Used_q];

%creating measurement matrix
A=Binv(q_select,:);

%%

Scale=10^2; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

% WorkingWithAll=VertDispResp(:, 1:end)*Scale;

WorkingWithAll=Input(2401:end, :)*Scale;  % validation data 1 time step to the 1000 time step
% WorkingWithAll=VertDispResp(8001:8010, :)*Scale;

y_All=WorkingWithAll(:, q_select);
Y_sense_All=WorkingWithAll(:, Used_q);

% for i=1:3000
for i=1:size(WorkingWithAll,1)



% WorkingWith=VertDispResp(i, 1:end)*Scale;



% y=(WorkingWith(q_select))';

y=y_All(i,:)';


% Y_sense=WorkingWith( q(1:K));


% lambda=0.08; 

lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
% lambda=3; 

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);



% [x_original, status_original]=l1_ls(Binv, WorkingWith', lambda, rel_tol);

% figure
% stem(xp); %hold on; plot(x_original)


%recovered signal in time domain
xprec=real(Binv*xp);
% xprec_pre=real(Binv*xp);
% xprec=xprec_pre*y_std+y_mean;


X_Reconstructed_unscaled(i,:)=xprec';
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

X_Reconstructed = X_Reconstructed_unscaled/Scale;

% save ReconstructedSS.mat X_Reconstructed q_select
save Reconstructed_ExptCantilever_CS_LHS_2021.mat X_Reconstructed q_select SpatialFunction T_sense Y_sense_All












