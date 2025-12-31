close all; clear; clc;
load('DataFig7D.mat')
figure;

subplot(1,2,1)
errorbar(bin_centers_clean,Emm_av_pup,Emm_av_err,'ro-', 'linewidth', 2);
xlim([0 2.5])
ylim([-0.05 1])
xlabel('Blink duration (s)')
ylabel('Pupil constriction (mm)')
title('Emmetropes (n: 2)')
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

subplot(1,2,2)
errorbar(bin_centers_clean,Myop_av_pup,Myop_av_err,'ro-', 'linewidth', 2);
xlim([0 2.5])
ylim([-0.05 1])
xlabel('Blink duration (s)')
ylabel('Pupil constriction (mm)')
title('Myopes (n: 2)', 'color', [0 0.5 0])
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');

sgtitle ('Subject average')