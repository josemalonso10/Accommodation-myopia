

close all; clear; clc;
load('DataFig7C.mat')
figure;

subplot(1,3,1)
errorbar(bin_centers_clean,Emm_pup,Emm_err,'ro-', 'linewidth', 2);
xlim([0 2.5])
ylim([0 1])
xlabel('Blink duration (s)')
ylabel('Pupil constriction (mm)')
title('100% contrast')
text(2,0.05, 'UM', 'FontSize',14)
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

TZ = 0:1/200:7; 
subplot(3,3,2)
plot(TZ, SB_p ,'b-', 'linewidth', 2); hold on;
plot([3.5 5.7], [4.75 4.75], 'k-', 'linewidth', 2); hold on;
text(3.5, 5.5, '-5D')
ylim([2 5])
xlim([0 7])
xlabel('Time (s)')
ylabel('Pupil diameter (mm)')
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)
text(1,2.5, '\color{red}ON', 'FontSize',10)
text(5,2.5, '\color{red}ON\color{blue}OFF',  'FontSize',10)

subplot(3,3,5)
plot(TZ, MB_p ,'-', 'linewidth', 2, 'color', [1 0.5 0]); hold on;
ylim([2 5])
xlim([0 7])
xlabel('Time (s)')
ylabel('Pupil diameter (mm)')
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)
text(2.5,2.5, '\color{red}ON', 'FontSize',10)
text(5,2.5, '\color{red}ON\color{blue}OFF',  'FontSize',10)

subplot(3,3,8)
plot(TZ, LB_p ,'r-', 'linewidth', 2); hold on;
ylim([2 5])
xlim([0 7])
xlabel('Time (s)')
ylabel('Pupil diameter (mm)')
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)
text(3,2.5, '\color{red}ON', 'FontSize',10)
text(5,2.5, '\color{red}ON\color{blue}OFF',  'FontSize',10)
text(1, 2.5, 'Blink', 'Rotation', 90, 'FontSize',10)

subplot(2,3,3)
TZ = -2.5:1/200:6.5; 
plot(TZ, Emm_norm_pup_blk(1,:), 'b-', 'linewidth', 2); hold on;
plot(TZ, Emm_norm_pup_blk(2,:), '-', 'linewidth', 2, 'color', [1 0.5 0]); hold on;
plot(TZ, Emm_norm_pup_blk(3,:), 'r-', 'linewidth', 2); hold on;
xlim([0.2 2.7])
ylim([0.7 1.1])
yticks([0.7:0.1:1])
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)
xlabel('Time (s)')
ylabel('Normalized pupil diameter')
title('Blink trigger')

subplot(2,3,6)
TZ = -4:1/200:5; 
plot(TZ, Emm_norm_pup_def(1,:), 'b-', 'linewidth', 2); hold on;
plot(TZ, Emm_norm_pup_def(2,:), '-', 'linewidth', 2, 'color', [1 0.5 0]); hold on;
plot(TZ, Emm_norm_pup_def(3,:), 'r-', 'linewidth', 2); hold on;
xlim([0 2.5])
ylim([0.7 1.1])
yticks([0.7:0.1:1])
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)
xlabel('Time (s)')
ylabel('Normalized pupil diameter')
title('Defocus trigger')

sgtitle('Example emmetrope')
set(gcf, 'Position', [1998,387,1095,432])