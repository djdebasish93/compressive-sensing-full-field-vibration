% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

% for this beam first few omega's are 5.8909  23.5629 53.0164 94.2513 147.2677 rad/sec
Real_omega=[13.3535, 36.8096, 72.1616, 119.2868, 178.1939];

% Real omega for fixed fixed beam (in rad/sec)
%   13.3535
%    36.8096
%    72.1616
%   119.2868
%   178.1939

% L=50; % total length of the beam is 10 m
mb=7860;        %density of material(steel) in kg/m^3
% ( Considering the simplest case that the whole beam is having the same area and same material)
width=0.5; % in m
height=1; % in m

I=1/12*width*height^3;         %moment of inertia in m^4
Ar=width*height;                             %area in m^2
E=2.1*10^11;                %young's modulus in N/m^2

Real_beta=sqrt(sqrt(mb*Ar/E/I)*Real_omega)

L=50; % total length of the beam is 10 m
Nel=1000; % say the number of elements in the finite element modelling
h=L/Nel;        %length of each element in meter
SpatialFunction=0:h:L;

ModeBetaL=Real_beta*L;
ModeBetaX=kron(Real_beta, SpatialFunction');

ConstantRatio=(cos(ModeBetaL)-cosh(ModeBetaL))./(sin(ModeBetaL)-sinh(ModeBetaL));
ConstantRatioMat=kron(ConstantRatio, ones(numel(SpatialFunction),1));

CosBetaX=cos(ModeBetaX);
SinBetaX=sin(ModeBetaX);
CoshBetaX=cosh(ModeBetaX);
SinhBetaX=sinh(ModeBetaX);

ModalProfile=(CosBetaX-CoshBetaX)-ConstantRatioMat.*(SinBetaX-SinhBetaX);

figure(1)
for i=1:4
    subplot(2,2,i)
    plot(SpatialFunction, ModalProfile(:,i));
end

figure(2)
for i=1:4
    subplot(2,2,i)
    plot(SpatialFunction, CoshBetaX(:,i));
end

figure(3)
for i=1:4
    subplot(2,2,i)
    plot(SpatialFunction, SinhBetaX(:,i));
end

figure(4)
for i=1:4
    subplot(2,2,i)
    plot(SpatialFunction, CosBetaX(:,i));
end

figure(5)
for i=1:4
    subplot(2,2,i)
    plot(SpatialFunction, SinBetaX(:,i));
end

SpatialFunction2=-L:h:0;
ModeBetaX2=kron(Real_beta, SpatialFunction2');
CoshBetaX2=cosh(ModeBetaX2);
SinhBetaX2=sinh(ModeBetaX2);

figure(6)
for i=1:4
    subplot(2,2,i)
    plot(SpatialFunction, CoshBetaX2(:,i));
end

figure(7)
for i=1:4
    subplot(2,2,i)
    plot(SpatialFunction, SinhBetaX2(:,i));
end











