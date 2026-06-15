clc;
clear;

%% Initilization

sampletimebase = 1e-7;
fgrid = 50;
fref = 50;
simutime = 10/fref;
fsw = 10000;
m = 0.9;
sample_pwm = 1/(2*fsw);

udc_init = 570;
deadtime = 2e-6;

Cdc = 2e-3;

% Filter
Lc = 5.1e-3;    
Lg = 5.1e-3;    
Cf = 4.97e-6;   
Rf = 7.54;      

% Task 13 (DAB)
%% Design values

fs = 10000;
n = 570/430;
P = 5000;
V1 = 570;
V2 = 430;
max_phi = 0.95*pi/2;

Llk_design = n*V1*V2*max_phi*(pi-abs(max_phi))/(2*pi^2*fs*P);

%% Simulation

Llk = Llk_design;

VDCin = 570;
VDCout = 430;
Pout = 5000;

Pmax = n*VDCin*VDCout*max_phi*(pi-abs(max_phi))/(2*pi^2*fs*Llk);

if abs(Pout) > abs(Pmax)
    error('Pout no longer possible, reduce power or change Llk');
end

phi = pi/2*(1 - sqrt(1 - 8*fs*Llk*abs(Pout)/(n*VDCin*VDCout))) * sign(Pout);

if phi > pi/2 || phi < -pi/2 || ~isreal(phi)
    error('Invalid phase shift value');
end

Tphi = phi/(2*pi*fs);
Ts = 1/fs;

Rload = VDCout^2 / Pout;

%% Currents

iL0 = (pi*(n*VDCout - VDCin) - 2*phi*n*VDCout)/(4*pi*fs*Llk);
iLTshift = iL0 + (VDCin + n*VDCout)*Tphi/Llk;
iLTs2 = iLTshift + (VDCin - n*VDCout)*(Ts/2 - Tphi)/Llk;

if VDCin == n*VDCout
    Irms_pri = sqrt(2/Ts*( ...
        Llk*((iL0 + Tphi*(VDCin + VDCout*n)/Llk)^3 - iL0^3)/(3*(VDCin + VDCout*n)) ...
        + iLTshift^2*(Ts/2 - Tphi)));
else
    Irms_pri = sqrt(2/Ts*( ...
        Llk*((iL0 + Tphi*(VDCin + VDCout*n)/Llk)^3 - iL0^3)/(3*(VDCin + VDCout*n)) ...
        + ((iLTshift*Llk + (Ts/2 - Tphi)*(VDCin - VDCout*n))^3 - iLTshift^3*Llk^3) ...
        /(3*Llk^2*(VDCin - VDCout*n))));
end

% Results

fprintf('\n **Filter values** \n');
fprintf('Lc = %.4e H (%.2f mH)\n', Lc, Lc*1e3);
fprintf('Lg = %.4e H (%.2f mH)\n', Lg, Lg*1e3);
fprintf('Cf = %.4e F (%.2f uF)\n', Cf, Cf*1e6);
fprintf('Rf = %.2f Ohm\n', Rf);

fprintf('\n **DAB parameters** \n');
fprintf('Llk = %.4e H (%.2f mH)\n', Llk, Llk*1e3);
fprintf('Phase shift phi = %.4f rad (%.2f deg)\n', phi, rad2deg(phi));
fprintf('Tphi = %.4e s\n', Tphi);

fprintf('\n **Power** \n');
fprintf('Pmax = %.2f W\n', Pmax);
fprintf('Pout = %.2f W\n', Pout);

fprintf('\n **Load** \n');
fprintf('Rload = %.2f Ohm\n', Rload);

fprintf('\n **Current** \n');
fprintf('Irms primary = %.2f A\n', Irms_pri);



