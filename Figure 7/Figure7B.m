close all; clear; clc;
load('DataFig7B.mat')
figure;

titles = {'1-3% contrast', '6-25% contrast', '50-100% contrast'};
for i = 1:3
    subplot(2,3,i)

    plot(Emm_blk(i,:), Emm_pup(i,:), 'ro-', 'linewidth', 2); hold on;
    errorbar(Emm_blk(i,:), Emm_pup(i,:),Emm_err(i,:), 'color', 'r')
    title(titles{i})
    set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)
    ylim([-0.02 1])
    xlim([-0.2 2.4])
    xlabel('Blink duration (s)')
    ylabel('Pupil constriction (mm)')
end
text(-2.94, 1.14, '12 emmetropes', 'FontSize',14)

for i = 1:3
    subplot(2,3,i+3)

    plot(Myop_blk(i,:), Myop_pup(i,:), 'ro-', 'linewidth', 2); hold on;
    errorbar(Myop_blk(i,:), Myop_pup(i,:),Myop_err(i,:), 'color', 'r')
    title(titles{i})
    ylim([-0.02 1])
    xlim([-0.2 2.4])
    set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
    xlabel('Blink duration (s)')
    ylabel('Pupil constriction (mm)')
end
text(-2.94, 1.14, '17 myopes', 'color', [0 0.5 0], 'FontSize',14)

set(gcf, 'Position',[2189,143,1063,624]);
