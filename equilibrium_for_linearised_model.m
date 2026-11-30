syms phi0
% Gravitational acceleration
g = 9.81;               % [m/s^2]

% Geometry
L23 = 0.05;             % Distance between points 2 and 3 [m]

% Masses
mc = 2.0;               % Mass of carriage [kg]
mh = 0.7;               % Mass of milling head [kg]

% Inertia
Jh2 = 1.2;              % Rotational inertia of milling head about point 2 [kg*m^2]

% PD controller (x-direction)
kPD = 380;              % Proportional gain [N/m]
xPD_ref = 0.5;          % Reference position [m]
dPD = 10;               % Derivative gain [N*s/m]

% Translational spring-damper (between points 1 and 2)
dx = 0.5;               % Damping coefficient [N*s/m]

% Rotational spring-damper
kphi = 100;             % Rotational stiffness [N*m/rad]

% For problems except D5.f and D6
dphi = 2;               % Rotational damping [N*m*s/rad]

% Reference angles
phi_ref = -0.5*pi;      % Reference angle of band brake [rad]
phi_h3 = (2/3)*pi;      % Relative angle of milling head [rad]

solve(mh*L23*g*cos(phi0-phi_h3)/kphi+phi0-phi_ref==0,phi0)