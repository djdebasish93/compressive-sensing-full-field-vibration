% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

load('ReconstructedSS2.mat')

Recon_Undam = X_Reconstructed*10^-6;
clearvars -except Recon_Undam

load('Reconstructed_SS_Damaged_Disp_NoNoise.mat')
Recon_Dam = X_Reconstructed*10^-8;
clearvars -except Recon_Undam Recon_Dam

load('VertDispResp.mat')

load('VertDispRespDamaged.mat')

% figure(1)
% for i=1:9
%     subplot(3,3,i)
%     plot(VertDispResp(:, 100*i));
%     hold on
%     plot(VertDispRespDamaged(:, 100*i));
% end

figure(2)
for i=1:9
    subplot(3,3,i)
    plot(VertDispResp(:, 100*i));
    hold on
    plot(Recon_Undam(:, 100*i));
end

figure(3)
for i=1:9
    subplot(3,3,i)
    plot(VertDispRespDamaged(:, 100*i));
    hold on
    plot(Recon_Dam(:, 100*i));
end
