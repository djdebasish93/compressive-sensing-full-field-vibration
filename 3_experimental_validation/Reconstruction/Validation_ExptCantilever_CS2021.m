% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2023).
% "Physics-Guided Real-Time Full-Field Vibration Response Estimation from Sparse Measurements Using Compressive Sensing"
% Sensors. https://doi.org/10.3390/s23010384
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear; close all

%% here i'm getting the profile of the sparse coefficient using less sensors to check whether 

% load VertDispResp_noise.mat

% load VertDispRespFF2.mat
% Input = VertDispResp;

AcceptablePixels = 1:556;

load('ExptDataReadyForCSDL.mat')
% Input = EdgeHistoryPhysicalUnit';
Input_old = [EdgeHistoryPhysicalUnit; zeros(1, size(EdgeHistoryPhysicalUnit, 2))]';

Input = Input_old(:, AcceptablePixels);

%% Dictionary

SpatialFunction_old = [BeamLocMeasured', 0];
SpatialFunction = SpatialFunction_old(AcceptablePixels);

load('ExptCantilever_CS_Dict2021.mat')

D_new = BinvX(AcceptablePixels, :);
Binv = normc(D_new);
SensorNo=6;

seed = 10;
rng(seed);
LHS = lhsdesign(SensorNo, 1);
SensorLocIndex = floor(LHS*491)+10;

Used_q = SensorLocIndex';
T_sense=SpatialFunction(Used_q);
q_select=[ Used_q];

%creating measurement matrix
A=Binv(q_select,:);

%%

Scale=10^2; % from the displacement time history it seems that the displacement order is 10^6. hence this scaling factor

% WorkingWithAll=VertDispResp(:, 1:end)*Scale;

WorkingWithAll=Input(1:2400, :)*Scale;  % validation data 1 time step to the 1000 time step
% WorkingWithAll=VertDispResp(8001:8010, :)*Scale;

p=2;  % this designates the p-norm
TrueData= WorkingWithAll/Scale;
MainSignalNorm = vecnorm(TrueData', p, 2);

y_All=WorkingWithAll(:, q_select);
% Y_sense_All=WorkingWithAll(:, q(1:K));

LambdaArray = [0.0001, 0.0005, 0.001, 0.005, 0.01, 0.05, 0.1, 1];


%%



for j=1:numel(LambdaArray)

for i=1:size(WorkingWithAll,1)

    y=y_All(i,:)';

    lambda = LambdaArray(j);
%     lambda=0.01; % if lambda is reduced, then it is spitting up more non-zero coefficient ( hence if you are using more no of sensors, try to increase the value of lambda)
    % lambda=3; 

rel_tol=0.01;     % study the variation in lambda
[xp, status]=l1_ls(A, y, lambda, rel_tol);

%recovered signal in time domain
xprec=real(Binv*xp);

X_Reconstructed_unscaled(i,:)=xprec';
i

end

X_Reconstructed = X_Reconstructed_unscaled/Scale;



% figure
% for i=1:10
%     subplot(5,2,i)
%     plot(X_Reconstructed(i, :));
%     hold on; plot(TrueData(i, :));
% end

errorMat = TrueData-X_Reconstructed;


SignalAvgErr = vecnorm(errorMat',p,2);  % the last quantity of this formula  represents the dimension along the operation gonna happen


AvgError(j) = 1/(numel(SignalAvgErr)-2)*sum((SignalAvgErr(2:end-1, 1))./(MainSignalNorm(2:end-1, 1)))*100;

clearvars X_Reconstructed X_Reconstructed_unscaled errorMat SignalAvgErr

end

figure
semilogx(LambdaArray, AvgError)

save ValidationTuning_ExptCantilever_CS.mat LambdaArray AvgError



figure
subplot(3,3,[1 2 4 5])
semilogx(LambdaArray, AvgError, '-s', 'linewidth', 3, 'MarkerSize',10, 'MarkerEdgeColor','k','MarkerFaceColor','r')
ylim([0.5 4.5])
ylabel('Average Error (%)','fontsize',24,'fontweight','bold','FontName','Times New Roman')
xlabel('\lambda','fontsize',24,'fontweight','bold','FontName','Times New Roman')
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [0 0] , 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on','YGrid', 'on','LineWidth',2);
set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)












