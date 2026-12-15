% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

x = 0:0.1:3;
y = 0:0.1:2;
[X,Y] = meshgrid(x,y);

X_n = X';
Y_n = Y';

SpatialFreq_Low_x=0.1; 
SpatialFreq_High_x=7;   % using first 6 modes
SpatialFreq_Array_x=SpatialFreq_Low_x:0.1:SpatialFreq_High_x;

SpatialFreq_Low_y=0.1; 
SpatialFreq_High_y=10;   % using first 6 modes
SpatialFreq_Array_y=SpatialFreq_Low_y:0.1:SpatialFreq_High_y;

SpatialFreq_Array_x_All = repelem(SpatialFreq_Array_x, numel(SpatialFreq_Array_y));
SpatialFreq_Array_y_All = repmat(SpatialFreq_Array_y, [1, numel(SpatialFreq_Array_x)]);

Alpha_X = X_n.*permute(SpatialFreq_Array_x_All, [1 3 2]);
Beta_Y = Y_n.*permute(SpatialFreq_Array_y_All, [1 3 2]);

Basis = sin(Alpha_X).*sin(Beta_Y);

% for i=1:numel(SpatialFreq_Array_x_All)
%     i
%     Z = Basis(:,:,i);
%     figure(1)
%     m=mesh(X_n, Y_n, Z)
%     pause
%     
% %     clf
% delete(m)
%     clearvars Z
% end

%%

Alpha_X_flat = X_n(:).*permute(SpatialFreq_Array_x_All, [1 3 2]);
Beta_Y_flat = Y_n(:).*permute(SpatialFreq_Array_y_All, [1 3 2]);

Basis_flat = sin(Alpha_X_flat).*sin(Beta_Y_flat);

Basis_flat_final = permute(Basis_flat, [1 3 2]);

save Basis_flat_final.mat Basis_flat_final






