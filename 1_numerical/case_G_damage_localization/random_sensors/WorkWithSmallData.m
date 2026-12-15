% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load SmallData.mat

Input_Healthy_Analytical = VertDispResp_small(:, 1:20:end);
Fs = 1000;

[Freq_Healthy_Analytical, Phi_Healthy_Analytical]=FDD(Input_Healthy_Analytical, Fs);

% Freq_Healthy_Analytical = Frq;
% Phi_Healthy_Analytical = phi;

Input_Damaged_Analytical = VertDispRespDamaged_small(:, 1:20:end);
[Freq_Damaged_Analytical, Phi_Damaged_Analytical]=FDD(Input_Damaged_Analytical, Fs);

Input_Healthy_Recon = ReconstructedHealthy_small(:, 1:20:end);
[Freq_Healthy_Recon, Phi_Healthy_Recon]=FDD(Input_Healthy_Recon, Fs);

Input_Damaged_Recon = ReconstructedDamaged_small(:, 1:20:end);
[Freq_Damaged_Recon, Phi_Damaged_Recon]=FDD(Input_Damaged_Recon, Fs);


save SmallData_FreqPhi.mat Freq_Healthy_Analytical Phi_Healthy_Analytical Freq_Damaged_Analytical Phi_Damaged_Analytical...
    Freq_Healthy_Recon Phi_Healthy_Recon Freq_Damaged_Recon Phi_Damaged_Recon