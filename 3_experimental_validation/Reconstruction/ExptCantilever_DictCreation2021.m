% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all;


%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% load VertDispResp_noise.mat

% load VertDispRespFF2.mat
% % load VertAccResp.mat
% Input = VertDispResp;

load('ExptDataReadyForCSDL.mat')
Input = [EdgeHistoryPhysicalUnit; zeros(1, size(EdgeHistoryPhysicalUnit, 2))]';

%% Just fathoming the range of beta
% for this beam first few omega's are 5.8909  23.5629 53.0164 94.2513 147.2677 rad/sec
% Real_omega=[13.3535, 36.8096, 72.1616, 119.2868, 178.1939];

f_real = [2.3610   14.7971   41.4365]; % ( in Hz)
Real_omega = f_real*2*pi;

% L=50; % total length of the beam is 10 m
mb=0.098;        %density of material(aluminum) in lb/ in^3
% ( Considering the simplest case that the whole beam is having the same area and same material)
width=2; % in m
height=0.035; % in m

I=1/12*width*height^3;         %moment of inertia in in^4
Ar=width*height;                             %area in in^2
E=10*10^6*32.2*12;                %young's modulus in lb/ in^2

Real_beta=sqrt(sqrt(mb*Ar/E/I)*Real_omega)

%%

% L=50; % total length of the beam is 10 m
% Nel=1000; % say the number of elements in the finite element modelling
% h=L/Nel;        %length of each element in meter
% SpatialFunction=0:h:L;
% SpatialFunction2=SpatialFunction(1:end);

SpatialFunction = [BeamLocMeasured', 0];


% SpatialFunction2=SpatialFunction;

SpatialFreq_Low=0.001; 
SpatialFreq_High=0.35;   % selected from the range of beta parameter
% n=1000;
% SpatialFreq_Array=linspace(SpatialFreq_Low, SpatialFreq_High, n);

SpatialFreq_Array=SpatialFreq_Low:0.001:SpatialFreq_High;

Binv_pre=kron(SpatialFunction', SpatialFreq_Array);
% Binv=sin(2*pi*Binv_pre);
Binv1=sin(Binv_pre);
Binv2=cos(Binv_pre);
Binv3=sinh(Binv_pre);
Binv4=cosh(Binv_pre);

BinvX=[Binv1, Binv2, Binv3, Binv4];
Binv=normc(BinvX);

% save ExptCantilever_CS_Dict2021.mat Binv BinvX