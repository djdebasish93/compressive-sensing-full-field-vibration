% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%
%   rectangular_plate_materials.m  ver 1.2  February 26, 2013
%
function[D,rho,mu,beta,thick]=rectangular_plate_materials_DJ(iu,L,W)
% %
% disp(' ');
% disp(' Enter plate type: ');
% disp(' 1=homogeneous 2=honeycomb-sandwich');
% ib=input(' ');
% %

ib = 1;

% if(ib==1)
% %
%     disp(' ');
%     disp(' Enter thickness (inch) ');
%     thick=input(' ');

% thick = 0.1; % it is in inch
thick = 0.005;   % this is not in inch ( i guess it's in meter)

%     [E,rho,mu]=materials(iu);
    [E,rho,mu]=materials_DJ(iu);
    D=E*(thick^3)/(12*(1-mu^2));
%    
% else
% %
%     [thick,D,rho,mu]=honeycomb_materials(iu,L,W);
% %
% end
%
beta=2*(1-mu);
%