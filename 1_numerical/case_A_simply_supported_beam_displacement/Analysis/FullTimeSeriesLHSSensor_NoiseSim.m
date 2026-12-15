% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% this code explores the sensor noise 

clc; clear; close all

load VertDispResp.mat
load ReconstructedSS_CS_LHS_2021.mat

load CS_Dict_SS.mat

% return

ActualDispReconstructed=X_Reconstructed;

MainInput = VertDispResp(2001:12000, :);
Comparison = ActualDispReconstructed;

AllLocation = 0:0.05:50;
Nel = 1000;

%% Location of sensors

SensorLocNo = sort(q_select(2:end-1));
SensorLocFromLeftInM = (SensorLocNo-1)/1000*50;


Used_q = SensorLocNo;

q_select=[1, Used_q, Nel+1];


A=Binv(q_select,:);

Scale=10^8; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

WorkingWithAll=VertDispResp(2001:12000, 1:end)*Scale;
y_All=WorkingWithAll(:, q_select);
Y_sense_All=WorkingWithAll(:, Used_q);
T_sense=sort(T_sense, 'ascend');


%% Add noise

Disp_pure = Y_sense_All;
Noise_percen = 0;
Nt = size(Disp_pure,1);

% Add measurement noise            % % calculate the rms of all measurements
Disp_noise=zeros(size(Disp_pure));
for i=1:size(Disp_pure,2)
   Noise_random=randn(Nt,1);
   Disp_noise(:,i)=Disp_pure(:,i)+(Noise_percen/100)*std(Disp_pure(:,i))*Noise_random/std(Noise_random);
end

Y_sense_All = Disp_noise;

%%

for i=500
% for i=1:size(WorkingWithAll,1)



WorkingWith=WorkingWithAll(i, 1:end)*Scale;
% WorkingWith=Y_sense_All(i, 1:end)*Scale;
% y=(WorkingWith(q_select))';
% Y_sense=WorkingWith(Used_q);

y = ([0, Y_sense_All(i,:), 0]*Scale)';
Y_sense = Y_sense_All(i,:)*Scale;


% y=y_All(i,:)';





% lambda=0.08; 

lambda=0.001; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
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




figure(5)
clf
% subplot(2,2,1); 
h1=plot(SpatialFunction, WorkingWith/Scale , 'b', 'LineWidth', 2); hold on;    % exact function
scatter(T_sense, Y_sense/Scale, 100, 'filled' , 'k'); hold on;
h2=plot(SpatialFunction, xprec/Scale ,'--r', 'LineWidth', 2);    % estimated values
hold on
% pause
% delete(h1);
% delete(h2)



% clearvars WorkingWith y Y_sense xp xprec
end

X_Reconstructed = X_Reconstructed_unscaled/Scale;

