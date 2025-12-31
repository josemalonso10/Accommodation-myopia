close all; clear; clc;
load('DataForFig5F.mat');

figure()

scatter(1,Emm, 'ko' ); hold on;
scatter(2,Myop, 'go' ); hold on;
bar(1, [nanmean(Emm)], 'facecolor', 'none', 'EdgeColor', 'k', 'LineWidth',2); hold on;
bar(2,[nanmean(Myop)], 'facecolor', 'none', 'EdgeColor', 'g', 'LineWidth',2); hold on;
errorbar(1, nanmean(Emm), Emm_err , 'k', 'linestyle', 'none', 'LineWidth',2, 'capsize', 20);
errorbar(2, nanmean(Myop), Myop_err , 'g', 'linestyle', 'none', 'LineWidth',2, 'capsize', 20);
title([sprintf('E: %.4f ± %.4f \n', (nanmean(Emm))  ,(nanstd(Emm))),'\color{green}', sprintf('M:%.4f ± %.4f ', (nanmean(Myop))  ,(nanstd(Myop)))])
ylabel('Accommodative change in pupil diameter (mm)');
ylim([0 1.6])
yticks(0:0.4:1.6)
xticks([1 2])
xticklabels({'E', '\color{green}M'});
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');
plot([ .5 2.5], [1.3 1.3], 'm-', 'linewidth', 2)

p= ranksum(Emm, Myop);
text(0.8,1.35,sprintf('p: %4g', p), 'color', 'm');


set(gcf, 'Position',[2231,253,592,591]);

