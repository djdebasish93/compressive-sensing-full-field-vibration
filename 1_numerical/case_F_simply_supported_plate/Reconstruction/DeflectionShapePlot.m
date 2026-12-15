% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

MainIndex= reshape(1:651, [31 21]);
NewMainIndex = MainIndex(2:end-1, 2:end-1);
NewMainIndexLong = NewMainIndex(:);

load VertDispResp.mat

NewVertDispResp=zeros(size(VertDispResp, 1), 651);
NewVertDispResp(:, NewMainIndexLong) = VertDispResp;


x = 0:0.1:3;
y = 0:0.1:2;
[X,Y] = meshgrid(x,y);

X_n = X';
Y_n = Y';


% for i=1:size(NewVertDispResp, 1)
%     
%     Z = reshape(NewVertDispResp(i, :)', [31 21]);
%     figure(1)
%     m=mesh(X_n, Y_n, Z)
%     pause(0.1)
%     
% %     clf
% delete(m)
%     clearvars Z
% end



i = 4000;
    Z = reshape(NewVertDispResp(i, :)', [31 21]);
    figure(1)
    m=mesh(X_n, Y_n, Z)
%     m=surf(X_n, Y_n, Z)
    colormap default
    colorbar
%     view(2)
    