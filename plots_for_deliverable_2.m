clear; clc; close all;
%Equilibrium positions
x0   = 0.5;
phi0 = -1.568;
q0 =[x0;phi0];
%% Loading the model 
% Non linear model
modelName1 = 'deliverable_2_simulink_original';
load_system(modelName1);

in1 = Simulink.SimulationInput(modelName1);
in1 = in1.setModelParameter( ...
    'Solver', 'ode4', ...
    'FixedStep', '0.01', ...
    'StartTime', '0', ...
    'StopTime', '10', ...
    'SaveOutput', 'on', ...
    'ReturnWorkspaceOutputs', 'on');

out1 = sim(in1);

%Simulation data
t_original = transpose(out1.q.Time);    
q_original = squeeze(out1.q.Data);     

x_original   = q_original(1,:);
phi_original = q_original(2,:);

% Linear model
modelName2 = 'deliverable_2_simulink_linearised';
load_system(modelName2);

in2 = Simulink.SimulationInput(modelName2);
in2 = in2.setModelParameter( ...
    'Solver', 'ode4', ...
    'FixedStep', '0.01', ...
    'StartTime', '0', ...
    'StopTime', '10', ...
    'SaveOutput', 'on', ...
    'ReturnWorkspaceOutputs', 'on');

out2 = sim(in2);

%Simulation data
t_linearised = transpose(out2.q.Time);    
q_linearised = squeeze(out2.q.Data);     

x_linearised   = q_linearised(1,:);
phi_linearised = q_linearised(2,:);


% Residuals
res_x   = x_original - x_linearised;
res_phi = phi_original - phi_linearised;

% RMSE
RMSE_x   = sqrt(mean(res_x.^2));
RMSE_phi = sqrt(mean(res_phi.^2));

fprintf('RMSE_x   = %.6e m\n', RMSE_x);
fprintf('RMSE_phi = %.6e rad\n', RMSE_phi);

%Plots

figure

plot(t_original,x_original,'k--','LineWidth',1.5)
hold on
plot(t_linearised,x_linearised,'r','LineWidth',1.5)

xlim([0 10])
ylim([0.285 0.616])

title('Carriage Position x(t)')
xlabel('Time [s]')
ylabel('x [m]')

legend('Non linear response','Linearised response','Location','best')
grid on
% Phi comparison 
figure

plot(t_original,phi_original,'k--','LineWidth',1.5)
hold on
plot(t_linearised,phi_linearised,'r','LineWidth',1.5)

xlim([0 10])
ylim([-2.238 -0.418])

title('Milling Head Absolute Angle \phi(t)')
xlabel('Time [s]')
ylabel('\phi [rad]')

legend('Non linear response','Linearised response','Location','best')
grid on
%Residuals

figure

subplot(2,1,1)
plot(t_original,res_x,'b','LineWidth',1.5)
yline(0,'k--')
grid on
ylabel('\Delta x [m]')
title(sprintf('Position Residual (RMSE = %.3e m)',RMSE_x))

subplot(2,1,2)
plot(t_original,res_phi,'m','LineWidth',1.5)
yline(0,'k--')
grid on
xlabel('Time [s]')
ylabel('\Delta\phi [rad]')
title(sprintf('Angle Residual (RMSE = %.3e rad)',RMSE_phi))






