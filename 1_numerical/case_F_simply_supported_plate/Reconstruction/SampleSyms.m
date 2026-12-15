% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

syms a1 a2 a3 a4 a5 b1 b2 b3 b4 b5 b6 x1 x2 x3 x4 y1 y2 y3

A = [a1, a2, a3, a4, a5];
X = [x1; x2; x3];

AX = kron(X, A);

B = [b1 b2 b3 b4 b5 ];
Y = [y1;y2;y3];

BY = kron(Y, B);

AXBY = kron(AX, BY)

