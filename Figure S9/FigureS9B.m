%copied PlotFig11b_250729.m

clear all 
close all

figure

plot(0:1:1000, lux_to_trolands(0:1:1000, 2), 'r-'); hold on;
% plot([0 1000], [0 4*pi*10^-6], 'k-'); hold on;
plot(0:1:1000, lux_to_trolands(0:1:1000, 4), 'k-'); hold on;
plot([0 1000], [lux_to_trolands(1000, 2) lux_to_trolands(1000, 2)], 'r--'); hold on;
R2 = lux_to_trolands(1000, 2); 
R4 = lux_to_trolands(0:1:1000, 4);
[x,R4idx] = find (R4==R2);
plot([R4idx], lux_to_trolands(1000, 2), 'rx', 'markersize', 10); hold on;

xlim([ 0 1000])
% ylim([ 0 13000])
set(gca, 'TickDir', 'out', 'fontsize', 8, 'linewidth', 2, 'Box', 'off', 'TickLength', [0.01, 0.01])

function trolands = lux_to_trolands(lux, pupil_diameter)
    % Check for valid pupil diameter (2 mm or 4 mm)
    if pupil_diameter == 2
        pupil_radius = 1; % 1 mm radius (2 mm diameter)
    elseif pupil_diameter == 4
        pupil_radius = 2; % 2 mm radius (4 mm diameter)
    else
        error('Invalid pupil diameter! Choose 2 mm or 4 mm.');
    end
    
    % Compute retinal illuminance in trolands
    trolands = lux  * (pupil_radius^2);
end
xlabel('Environment illuminance (lux)')
ylabel ('Retinal illuminance (trolands)')

legend ('\color{red}2 mm pupil diameter', '\color{black}4 mm pupil diameter', 'box', 'off')

