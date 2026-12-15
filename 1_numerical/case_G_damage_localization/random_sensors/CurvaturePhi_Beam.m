% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
function [PhiCurvature] = CurvaturePhi_Beam(Phi)
% curvature found out on the basis of central difference method

[NosModes, SpatialPts] = size(Phi);
Length = 50;
h = Length/(SpatialPts-1);

ExtendedPhi = [zeros(NosModes, 1), Phi, zeros(NosModes, 1)];

Phi_Future = ExtendedPhi(:, 3:end);
Phi_Past = ExtendedPhi(:, 1:end-2);
Phi_Present = ExtendedPhi(:, 2:end-1);

PhiCurvature = (Phi_Future+Phi_Past-2*Phi_Present)./h^2;


end

