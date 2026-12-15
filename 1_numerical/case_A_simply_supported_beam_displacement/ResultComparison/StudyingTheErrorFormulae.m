% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% This code compares the DISPLACEMENT RESPONSE 
% for only the no noise case scenario only


clc; clear; close all

load VertDispResp.mat
load ReconstructedSS2.mat

ActualDispReconstructed=X_Reconstructed/10^6;

MainInput = VertDispResp;
Comparison = ActualDispReconstructed;


ErrorMat = MainInput-Comparison;

Norm2_Perc = norm(ErrorMat)/norm(MainInput)*100
NormFro_Perc = norm(ErrorMat, 'fro')/norm(MainInput, 'fro')*100


for i=1:20
    Norm2_Perc_Hist(i) = norm(ErrorMat(1:i*1000+1, :))/norm(MainInput(1:i*1000+1, :))*100;
    NormFro_Perc_Hist(i) = norm(ErrorMat(1:i*1000+1, :), 'fro')/norm(MainInput(1:i*1000+1, :), 'fro')*100;
end

figure;
plot(1:20, Norm2_Perc_Hist);
hold on
plot(1:20, NormFro_Perc_Hist);


%%

TemporalPts = size(ErrorMat, 1);   
SpatialPts = size(ErrorMat, 2);

% VertDispResp_SpatialNorm = vecnorm(MainInput, 2, 1);
% 
% % first checking at which spatial points the error is worst
% 
% SpatialError = vecnorm(ErrorMat, 2, 1);  % it is the root mean square error
% SpatialError_Avg = SpatialError/TemporalPts;  % this averaging is not intended
% 
% [MaxVal, MaxLoc] = max(SpatialError_Avg);
% 
% SpatialError_perc = (SpatialError.^2)./(VertDispResp_SpatialNorm.^2)*100; % percentage reconstruction error based on the signal energy
% SpatialError_perc(1)=0;
% SpatialError_perc(end)=0;
