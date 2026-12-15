% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% Undamaged Displacement Response (Analytical)

% First 5 frequencies of the structure is  0.9375, 3.7501, 8.4378,
% 15.0006,  23.4384 (Force cut offwas 20 Hz)

% experimentally obtained frequencies from FFT (0.9, 3.7, 8.45, 14.85 Hz)


%% Undamaged Displacement Response (Analytical)

% load VertDispResp.mat
% Input = VertDispResp;

% load VertDispRespDamaged.mat
% Input = VertDispRespDamaged;

% load ReconstructedSS2.mat
% Input=X_Reconstructed/10^6;

% load Reconstructed_SS_Damaged_Disp_NoNoise.mat
% load Reconstructed_SS_Damaged_Disp_NoNoise_EquidistantSensor.mat
% Input=X_Reconstructed/10^8;

load Reconstructed_SS_Damaged_Disp_NoNoise_DiffTry.mat
Input=X_Reconstructed;

SomePointResponse = Input(:, 401);
fs = 1000;
[f, P1] = DJ_FFT(SomePointResponse, fs);

plot(f, P1);
xlim([0 25])

% f_expt = [0.9, 3.7, 8.45, 14.85];  % for analytical healthy/same for reconstruction healthy
f_expt = [0.9, 3.7, 8.3, 14.85]; % for analytical damaged/ same for reconstruction damaged


%% FDD (consuming a lot of time as power spectral density function has to be calculated in all of the spatial points)
% tic
% Input = VertDispResp;
% Fs = 1000;
% 
% [Frq,phi]=FDD(Input,Fs);
% toc

%% Trying TDD then (TDD successful and less time consuming)

fn = f_expt;
fnMin = fn-0.3;
fnMax = fn+0.3;
fs = 1000;
Az = Input';

tic
[phi, zeta, eta] = TDD(Az, fs, fn, fnMin, fnMax);
toc

figure;
for i=1:4
subplot(2,2,i);
plot(phi(i,:))
end

% save HealthyDispPhiAnalytical.mat phi zeta
% save DamagedDispPhiAnalytical.mat phi zeta
%

% save HealthyDispPhiReconstructed.mat phi zeta
% save DamagedDispPhiReconstructed.mat phi zeta

save DamagedDispPhiReconstructed_MoreSensor.mat phi zeta

