% =========================================================================
% Solar PV System Sizing Calculator (Iraq Context)
% Calculates Inverter, Panels, Batteries, and Wiring Configuration
% =========================================================================

clc; clear; close all;

%% 1. Constants & Assumptions
grid_voltage = 220;            % Standard AC Voltage in Iraq
psh = 5;                       % Average Peak Sun Hours for Iraq
system_loss_factor = 1.3;      % Accounts for dust, heat, and wire losses
inverter_margin = 1.25;        % 25% safety margin for the inverter
dod = 0.6;                     % Depth of Discharge for batteries (60% limit)
inv_efficiency = 0.85;         % Battery/Inverter system efficiency 

%% 2. User Inputs
disp('--- Iraqi Solar PV Sizing Tool ---');
desired_amps = input('Enter desired capacity in Amperes (e.g., 10): ');
run_hours = input('Enter expected run time per day (hours): ');
sys_voltage = input('Enter Battery System Voltage (e.g., 24 or 48): ');
days_autonomy = input('Enter days of battery autonomy (e.g., 1): ');

% Panel specific inputs
panel_rating = input('Enter the wattage of a single PV panel (e.g., 550): ');
panel_voltage = input('Enter the nominal voltage of a single PV panel (e.g., 24 or 48): ');

%% 3. Core Calculations
% --- Load Calculations ---
total_watts = desired_amps * grid_voltage;
daily_energy_wh = total_watts * run_hours;

% --- Inverter Sizing ---
inverter_size_w = total_watts * inverter_margin;

% --- Base Panel Sizing ---
energy_needed_pv = daily_energy_wh * system_loss_factor;
total_wp_needed = energy_needed_pv / psh;
raw_num_panels = ceil(total_wp_needed / panel_rating); 

% --- Wiring Configuration (Series & Parallel) ---
% 1. How many panels in series to meet the battery/system voltage?
% Use max(1, ...) to ensure at least 1 panel is in the string.
panels_in_series = max(1, ceil(sys_voltage / panel_voltage));

% 2. How many parallel strings do we need to meet the total panel count?
strings_in_parallel = ceil(raw_num_panels / panels_in_series);

% 3. Adjust total panels to ensure a perfectly symmetric array
% (You cannot have a partial string in a professional installation)
adjusted_total_panels = panels_in_series * strings_in_parallel;

% --- Battery Sizing ---
battery_capacity_ah = (daily_energy_wh * days_autonomy) / (sys_voltage * dod * inv_efficiency);

%% 4. Display Results
fprintf('\n==========================================\n');
fprintf('         SYSTEM REQUIREMENTS\n');
fprintf('==========================================\n');
fprintf('1. Total Daily Load:     %.2f Wh/day\n', daily_energy_wh);
fprintf('2. Minimum Inverter:     %.0f Watts\n', inverter_size_w);
fprintf('3. Battery Capacity:     %.0f Ah (at %dV)\n', battery_capacity_ah, sys_voltage);
fprintf('\n--- SOLAR ARRAY WIRING ---\n');
fprintf('Raw Panels Needed:       %d\n', raw_num_panels);
fprintf('Panels per String (Series):   %d\n', panels_in_series);
fprintf('Number of Strings (Parallel): %d\n', strings_in_parallel);
fprintf('Final Adjusted Panel Count:   %d panels (%dW total array)\n', adjusted_total_panels, (adjusted_total_panels * panel_rating));
fprintf('==========================================\n');