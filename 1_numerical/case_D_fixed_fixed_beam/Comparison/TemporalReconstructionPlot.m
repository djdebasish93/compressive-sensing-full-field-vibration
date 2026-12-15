% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% This code compares the DISPLACEMENT RESPONSE 
% for only the no noise case scenario only


% clc; clear; close all

load VertDispRespFF2.mat

load Reconstructed_FF_Disp_NoNoise.mat

ActualDispReconstructed=X_Reconstructed/10^6;

MainInput = VertDispResp;
Comparison = ActualDispReconstructed;

figure
plot(MainInput(2000, :));
hold on
plot(Comparison(2000,:))


figure
for i=1:9
    subplot(3,3,i);
    plot(MainInput(:,100*i));
    hold on
    plot(Comparison(:,100*i));
end