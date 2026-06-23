# Solar-Panel-Sizing-Iraq
A MATLAB tool that sizes solar panels, batteries, and inverters based on desired Amperage, specifically designed for Iraqi electricity standards.
Iraqi Solar PV System Sizing Calculator

📌 Project Overview

In Iraq, electricity is frequently supplied by neighborhood generators ("Sahb") and is measured and priced by the Ampere (Amp). When transitioning to solar energy, customers often ask for systems based on this familiar metric (e.g., "I need a 10 Amp solar system").

This MATLAB project translates a customer's desired "Amperage" into a fully sized, professional Solar PV system. It calculates the required inverter size, the number of solar panels, the specific series/parallel wiring configuration, and the necessary battery bank capacity.

🧮 The Engineering Mathematics

Before writing code, we must define the physics and electrical engineering rules used to size the system.

1. Load Calculation (Power & Energy)

To size equipment, we must convert Amperes into Power (Watts) and Energy (Watt-hours).

Total Power (Watts): The instantaneous draw of the appliances.

$$Power = Amperes \times AC Voltage$$

Total Daily Energy (Watt-hours/day): How much energy is consumed over time.

$$Energy = Power \times Daily Run Hours$$

2. Inverter Sizing

The inverter converts DC power from the panels/batteries into AC power for the house. It must handle the total continuous power, plus a safety margin for device startup surges (usually 25%).

$$Minimum Inverter Size (W) = Total Power \times 1.25$$

3. Solar Panel Sizing

Solar panels don't operate at 100% efficiency due to heat, dust, and wiring losses. We must over-size the energy requirement by a "System Loss Factor" (typically 30%, or 1.3). Furthermore, Iraq receives an average of 5 Peak Sun Hours (PSH) per day.

$$Required Array Energy = Total Daily Energy \times 1.3$$

$$Required Array Power (Watts) = \frac{Required Array Energy}{Peak Sun Hours}$$

$$Raw Number of Panels = \text{Round Up} \left( \frac{Required Array Power}{Rating of One Panel} \right)$$

4. Wiring Configuration (Series & Parallel)

Solar panels must be wired correctly to match the battery/inverter system voltage (usually 24V or 48V).

Strings (Series): Panels connected end-to-end to increase voltage.

$$Panels in Series = \text{Round Up} \left( \frac{System Voltage}{Panel Voltage} \right)$$

Parallel: Strings connected side-by-side to increase current.

$$Strings in Parallel = \text{Round Up} \left( \frac{Raw Number of Panels}{Panels in Series} \right)$$

Final Panel Count: Must be perfectly symmetrical.

$$Adjusted Total Panels = Panels in Series \times Strings in Parallel$$

$$---------------------------------$$

5. Battery Bank Sizing

Batteries are measured in Amp-hours (Ah). We must account for the System Voltage, Days of Autonomy (how many days the system runs without sun), Depth of Discharge (DoD - to prevent battery damage), and Inverter Efficiency (usually 85%).

$$Battery Capacity (Ah) = \frac{Total Daily Energy \times Days of Autonomy}{System Voltage \times DoD \times Efficiency}$$

$$---------------------------------$$

💻 MATLAB Code Implementation

Here is how the mathematics above are translated into MATLAB variables and logic.

Constants Definition

At the top of the script, we define our constants based on standard Iraqi conditions and electrical safety rules:

grid_voltage = 220;                    % Standard AC Voltage

psh = 5;                       % (Peak Sun Hours)

system_loss_factor = 1.3;      % (30% loss from heat/dust)

inverter_margin = 1.25;        % (25% safety margin)

dod = 0.6;                     % (60% Depth of discharge limit)

inv_efficiency = 0.85;         % (85% conversion efficiency)


$$---------------------------------$$


1. Load Translation

Translating customer inputs (desired_amps, run_hours) into physical energy metrics.


total_watts = desired_amps * grid_voltage;          % Calculates Power (W)

daily_energy_wh = total_watts * run_hours;          % Calculates Energy (Wh)


$$---------------------------------$$


2. Inverter Sizing

Applying the safety margin variable to the total watts.

inverter_size_w = total_watts * inverter_margin; 


$$---------------------------------$$


3 & 4. Panel Sizing and Wiring Logic

Using MATLAB's ceil() function to ensure we always round up to the nearest whole panel (you cannot buy a fraction of a solar panel). We use max(1, ...) to ensure a string always has at least one panel.

% Calculate raw count

energy_needed_pv = daily_energy_wh * system_loss_factor;

total_wp_needed = energy_needed_pv / psh;

raw_num_panels = ceil(total_wp_needed / panel_rating); 

$$--$$

% Calculate Series configuration

panels_in_series = max(1, ceil(sys_voltage / panel_voltage));

$$--$$

% Calculate Parallel configuration

strings_in_parallel = ceil(raw_num_panels / panels_in_series);

$$--$$

% Final symmetrical array

adjusted_total_panels = panels_in_series * strings_in_parallel;


$$---------------------------------$$


5. Battery Sizing

Applying the long division formula accurately using brackets to ensure the denominator is calculated first.

battery_capacity_ah = (daily_energy_wh * days_autonomy) / (sys_voltage * dod * inv_efficiency);


$$---------------------------------$$


🚀 How to Run the Project

1- Download Pv Projects.zip

2- Unzip the file

3- Open MATLAB and navigate to the folder containing SolarSizer.m.

4- Click Run or type SolarSizer in the Command Window.

5- Follow the on-screen prompts to input your customer's requirements (Desired Amperes, Run Time, System Voltage, Panel Rating).

6- The script will output a clean, formatted "System Requirements" report.
