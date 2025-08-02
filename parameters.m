clear;
clc;

% Calc Max_Torque
% Assuming Max_Power = 70 kW, and knee_speed = 2100 rpm
Max_Power = 70000;
knee_speed = 2100;
Max_Torque = ((Max_Power*60)/(2*pi*knee_speed));

% Coverting from adc_signal to throttle_ratio
adc_sig = linspace(0,1023,1024);
throttle_ratio = linspace(0,1,1024);

% The value of Limp mode
limp_value = min((0.1*Max_Torque), 30);