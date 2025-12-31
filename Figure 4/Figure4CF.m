clc; clear all; close all;
load('DataForFig4CF.mat')

subplot(211)

plot(Emm_t, Emm_v, 'k', 'linewidth', 2); hold on;
plot(Emm_tp, Emm_p, 'r', 'linewidth', 2); hold on;
xlim([ 170 192])
xticks([170:5:200])
xticklabels({'0', '5', '10', '15', '20'})

title('MD', 'FontSize',10)
ylim([-0.1 1.2])
xlabel('Recording time (seconds)')
ylabel('Normalized responses')
text(172,-0.01, 'Vergence', 'fontsize', 10)
text(182,-0.01, 'Pupil', 'fontsize', 10, 'color', 'r')
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');

subplot(212)

plot(Myop_t, Myop_v, 'k', 'linewidth', 2); hold on;
plot(Myop_tp, Myop_p, 'r', 'linewidth', 2); hold on;
xlim([ 478.22 478.22+22])
xticks([478.22:5:478.22+22])
xticklabels({'0', '5', '10', '15', '20'})

title('MF (-6.25 D)', 'FontSize',10, 'color', [0 0.5 0])
ylim([-0.1 1.2])
xlabel('Recording time (seconds)')
ylabel('Normalized responses')
text(480,-0.01, 'Vergence', 'fontsize', 10)
text(490,-0.01, 'Pupil', 'fontsize', 10, 'color', 'r')
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');

set(gcf, 'Position', [2016,258,238,512]);