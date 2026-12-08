clear;
clc;
close all;

%% Given Requirements
T = 600;          % Applied torque (in•lbf)
a = 0.04;         % Crack depth (in)
N = 1e5;          % Required fatigue cycles

delta_req = 1;    % Required deflection (in)
Xo_req = 2;       % Required static FoS
XK_req = 2;       % Required fracture FoS
XS_req = 1.5;     % Required fatigue FoS

%{
Must not reach fatigue failure before 10^5 loading cycles
Any material
Minimize cost, weight, and environmental impacts when possible
%}

%% Geometry
% Handle
L = 28;           % Effective length (in)
h = 0.425;         % Width (in)
b = 0.8;          % Thickness (in)

% Drive tip
w = 3/8;          % Thickness (in) --> This is a square shape so use for 2 length measurements
d = .5;           % Length (in) --> This is the length of drive tip

%% Material Properties
name = 'AerMet 100, High Alloy Steel, Solution Treated and Aged'; % Values taken as midpoint of ranges produced from Granta

E = 28.7e6;       % Young's modulus (psi)
nu = 0.306;        % Poisson's ratio
sy = 247.5e3;       % Yield strength (psi)
su = 295e3;       % Ultimate tensile strength (psi)
KIC = 114e3;     % Fracture toughness (psi √in)
sf = 159e3;      % Fatigue strength at 1e5 cycles (psi)
rho = 0.285;     % Density (lb/in^3)
grav_cost = 16; % Gravimetric material cost ($/lb)

material_type = 'ductile'; % 'ductile' or 'brittle'
recyclable = 'yes'; % Following values from Granta Database
fresh_water_resistance = 'acceptable';
machinability = 'average';

%% Factor of Safety Calculations
P = T/L; % Solve for required force to create desired torque

I = (b*h^3)/12; % Moment of inertia for bending caused by P with length L

c = h/2; % Distance from center axis

M_max = T;

smax_static = (M_max*c)/I;

delta = (P*L^3)/(3*E*I); % Cantilever beam deflection for point force at end

% Yield Check

Xy = sy/smax_static; % Factor of Safety for yield for ductile materials
Xu = su/smax_static; % Factor of Safety for yield for brittle failure

if strcmpi(material_type,'ductile')
   Xo = Xy;
elseif strcmpi(material_type,'brittle')
   Xo = Xu;
else
   error('Invalid material type')
end                                     % This chooses which failure mode depending if the material is brittle or ductile

% Fracture Check

alpha = a/h; % Ratio between crack depth and width of torque wrench

F = sqrt((2/(pi*alpha))*tan((pi*alpha)/2))*((0.923 + 0.199*(1-sin((pi*alpha)/2))^4)/cos((pi*alpha)/2)); % F coefficient for stress intensity factor

KI = F*smax_static*sqrt(pi*a);

XK = KIC/KI;

% Fatigue Check

sm = 0; % Fully reversed loading from ±600 in•lbf gives a mean stress of 0
sa = smax_static; % sm = 0 means that sa needs to reach smax

XS = (sa/sf + sm/su)^-1;

% Drive Tip Static Check

tau_drive = T/(0.208*w^3); % Shear in a square cross section in torsion

s_vm_drive = sqrt(3)*tau_drive;

Xy_drive = sy/s_vm_drive;  % Ductile failure FoS
Xu_drive = su/tau_drive;   % Brittle failure FoS

if strcmpi(material_type,'ductile')
   Xo_drive = Xy_drive;
elseif strcmpi(material_type,'brittle')
   Xo_drive = Xu_drive;
else
   error('Invalid material type')
end

% Drive Tip Fatigue Check

sm_drive = 0;             % Fully reversed loading
sa_drive = s_vm_drive;    % Equivalent alternating stress

XS_drive = (sa_drive/sf + sm_drive/su)^-1; % Drive fatigue Factor of Safety

% Drive Tip Fracture Check

Sg_drive = tau_drive;    % Maximum principal stress
F_drive = 1.12;          % Approximate shallow edge crack factor

KI_drive = F_drive*Sg_drive*sqrt(pi*a);

XK_drive = KIC/KI_drive;

%% Cost, Weight, and Environmental Impacts
% These values assume a perfectly rectangular handle bar and rectangular drive tip.
vol = b*h*L + w*w*d;
weight = vol*rho;
cost = weight*grav_cost;

%% Display Results
if delta >= delta_req
   disp('Deflection: PASS')
else
   disp('Deflection: FAIL')
end

if Xo >= Xo_req
   disp('Static FoS: PASS')
else
   disp('Static FoS: FAIL')
end

if Xo_drive >= Xo_req
   disp('Drive Static FoS: PASS')
else
   disp('Drive Static FoS: FAIL')
end

if XK >= XK_req
   disp('Fracture FoS: PASS')
else
   disp('Fracture FoS: FAIL')
end

if XK_drive >= XK_req
   disp('Drive Nib Fracture FoS: PASS')
else
   disp('Drive Nib Fracture FoS: FAIL')
end

if XS >= XS_req
   disp('Fatigue FoS: PASS')
else
   disp('Fatigue FoS: FAIL')
end

if XS_drive >= XS_req
   disp('Drive Nib Fatigue FoS: PASS')
else
   disp('Drive Nib Fatigue FoS: FAIL')
end

status = {'FAIL','PASS'};

fprintf('\n============================================\n');
fprintf('        TORQUE WRENCH DESIGN ANALYSIS\n');
fprintf('============================================\n');

fprintf('\n--- MATERIAL ---\n');

fprintf('Material:              %s\n', name);
fprintf('Material Type:         %s\n', material_type);
fprintf('Young''s Modulus:        %.2f Msi\n', E/1e6);
fprintf('Poisson''s Ratio:        %.2f\n', nu);
fprintf('Yield Strength:        %.2f ksi\n', sy/1000);
fprintf('Ultimate Strength:     %.2f ksi\n', su/1000);
fprintf('Fracture Toughness:    %.2f ksi*sqrt(in)\n', KIC/1000);
fprintf('Fatigue Strength:      %.2f ksi\n', sf/1000);

fprintf('\n--- GEOMETRY ---\n');

fprintf('Handle Length:         %.3f in\n', L);
fprintf('Handle Width:          %.3f in\n', h);
fprintf('Handle Thickness:      %.3f in\n', b);
fprintf('Drive Width:           %.3f in\n', w);
fprintf('Drive Length:          %.3f in\n', d);
fprintf('Moment of Inertia:     %.6f in^4\n', I);

fprintf('\n--- LOADING AND STRESS ---\n');

fprintf('Applied Torque:        %.2f in•lbf\n', T);
fprintf('Applied Force:         %.2f lbf\n', P);
fprintf('Maximum Moment:        %.2f in•lbf\n', M_max);
fprintf('Maximum Normal Stress: %.2f ksi\n', smax_static/1000);
fprintf('Mean Stress:           %.2f ksi\n', sm/1000);
fprintf('Alternating Stress:    %.2f ksi\n', sa/1000);
fprintf('Nib Shear Stress:      %.2f ksi\n', tau_drive/1000);
fprintf('Nib von Mises Stress:  %.2f ksi\n', s_vm_drive/1000);

fprintf('\n--- FRACTURE ANALYSIS ---\n');

fprintf('Crack Depth:           %.3f in\n', a);
fprintf('Crack Ratio (a/h):      %.4f\n', alpha);
fprintf('Geometry Factor:       %.4f\n', F);
fprintf('Stress Intensity:      %.2f ksi*sqrt(in)\n', KI/1000);
fprintf('Nib Principal Stress:  %.2f ksi\n', Sg_drive/1000);
fprintf('Nib Geometry Factor:   %.4f\n', F_drive);
fprintf('Nib Stress Intensity:  %.2f ksi*sqrt(in)\n', KI_drive/1000);

fprintf('\n--- SAFETY FACTORS ---\n');

fprintf('Yield FoS:             %.3f\n', Xy);
fprintf('Ultimate Strength FoS: %.3f\n', Xu);
fprintf('Selected Static FoS:   %.3f\n', Xo);
fprintf('Fracture FoS:          %.3f\n', XK);
fprintf('Fatigue FoS:           %.3f\n', XS);
fprintf('Design Fatigue Cycles: %.0f\n', N);
fprintf('Nib Yield FoS:         %.3f\n', Xy_drive);
fprintf('Nib Ultimate FoS:      %.3f\n', Xu_drive);
fprintf('Nib Static FoS:        %.3f\n', Xo_drive);
fprintf('Nib Fracture FoS:      %.3f\n', XK_drive);
fprintf('Nib Fatigue FoS:       %.3f\n', XS_drive);

fprintf('\n--- DEFLECTION AND SENSITIVITY ---\n');

fprintf('Handle Deflection:     %.4f in\n', delta);
fprintf('Wrench Sensitivity:    %.6f in/(in•lbf)\n', delta/T);

fprintf('\n--- WEIGHT AND COST ---\n');

fprintf('Total Volume:          %.4f in^3\n', vol);
fprintf('Total Weight:          %.3f lb\n', weight);
fprintf('Material Price:        $%.2f/lb\n', grav_cost);
fprintf('Total Material Cost:   $%.2f\n', cost);

fprintf('\n--- ENVIRONMENTAL AND MANUFACTURING ---\n');

fprintf('Recyclable:            %s\n', recyclable);
fprintf('Freshwater Corrosion Resistance: %s\n', fresh_water_resistance);
fprintf('Machinability:         %s\n', machinability);

fprintf('\n============================================\n');
fprintf('             DESIGN REQUIREMENTS\n');
fprintf('============================================\n');

fprintf('%-22s %10s %10s %8s\n', ...
   'Requirement','Actual','Required','Status');

fprintf('%-22s %10.3f %10.3f %8s\n', ...
   'Deflection',delta,delta_req,status{1+(delta>=delta_req)});

fprintf('%-22s %10.3f %10.3f %8s\n', ...
   'Static FoS',Xo,Xo_req,status{1+(Xo>=Xo_req)});

fprintf('%-22s %10.3f %10.3f %8s\n', ...
   'Nib Static FoS',Xo_drive,Xo_req,status{1+(Xo_drive>=Xo_req)});

fprintf('%-22s %10.3f %10.3f %8s\n', ...
   'Fracture FoS',XK,XK_req,status{1+(XK>=XK_req)});

fprintf('%-22s %10.3f %10.3f %8s\n', ...
   'Nib Fracture FoS',XK_drive,XK_req, ...
   status{1+(XK_drive>=XK_req)});

fprintf('%-22s %10.3f %10.3f %8s\n', ...
   'Fatigue FoS',XS,XS_req, ...
   status{1+(XS>=XS_req)});

fprintf('%-22s %10.3f %10.3f %8s\n', ...
   'Drive Fatigue FoS',XS_drive,XS_req, ...
   status{1+(XS_drive>=XS_req)});

fprintf('--------------------------------------------\n');

all_pass = delta >= delta_req && ...
   Xo >= Xo_req && ...
   Xo_drive >= Xo_req && ...
   XK >= XK_req && ...
   XK_drive >= XK_req && ...
   XS >= XS_req && ...
   XS_drive >= XS_req;

if all_pass
   fprintf('OVERALL: DESIGN PASSES ALL REQUIREMENTS\n');
else
   fprintf('OVERALL: DESIGN DOES NOT MEET REQUIREMENTS\n');
end

fprintf('============================================\n');
