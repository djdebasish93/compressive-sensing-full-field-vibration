% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% We need to make movie form this files

clc; clear; close all

load VertDispResp.mat
Input1=VertDispResp;

% load VertDispResp_noise.mat
load VertDispResp_noise_1perc.mat
Input2=VertDispResp_noise;

% load VertDispResp_noise2.mat
% Input2=VertDispResp_noise2;

% Perfectly smooth and obviously reconstructable(Displacement GOOD)


% load VertAccResp.mat
% Input1=VertAccResp;
% 
% % Observation: If we plot the acceleration time history plot, only thing i
% % can see is a spike in the forcing function location: Most probably the
% % LASSO algorithm won't be able to reconstruct. 

% load VertVelResp.mat
% Input1=VertVelResp;
% Perfectly smooth and obviously reconstructable (Velocity GOOD)


% load VertDispRespDamaged.mat
% load VertDispRespDamaged2.mat

MaxVal=max(abs(Input1(:)));


figure
for i=1:size(Input1,1)
    i
    h1=plot(Input1(i,:), 'b'); hold on;
    h2=plot(Input2(i,:), 'r'); hold on;
    xlim([0 1000]); ylim([-MaxVal MaxVal]); 
%     h2=plot(VertDispRespDamaged(i,:), 'r'); hold on;
%     h3=plot(VertDispRespDamaged2(i,:), 'k'); hold on;
    pause(0.1); 
    delete(h1); delete(h2);% delete(h3);
end

%% Animation all