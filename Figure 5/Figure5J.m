close all; clear; clc;
load('DataForFig5J.mat')

figure()

scatter(1,Emm, 'ko' ); hold on;
scatter(2,Myop, 'go' ); hold on;
bar(1, [nanmean(Emm)], 'facecolor', 'r', 'EdgeColor', 'r', 'LineWidth',2); hold on;
bar(2,[nanmean(Myop)], 'facecolor', 'r', 'EdgeColor', 'r', 'LineWidth',2); hold on;
errorbar(1, nanmean(Emm), Emm_err , 'r', 'linestyle', 'none', 'LineWidth',2, 'capsize', 20);
errorbar(2, nanmean(Myop), Myop_err , 'r', 'linestyle', 'none', 'LineWidth',2, 'capsize', 20);
title([sprintf('E: %.4f ± %.4f \n', (nanmean(Emm))  ,(nanstd(Emm))),'\color{green}', sprintf('M:%.4f ± %.4f ', (nanmean(Myop))  ,(nanstd(Myop)))])
xticks([1 2])
xticklabels({'E', '\color[rgb]{0 0.5 0}M'})
text(2.5, -0.2, '25 - 100% contrast', 'Rotation', 90)
ylabel('\color{red}ON \color{black} - \color{blue}OFF \color{black} normalized pupil constriction')
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

plot([1,2], [-0.3 -0.3], 'm-', 'linewidth',2)
p = ranksum(Emm, Myop);
text(1.5,-0.35, sprintf('p: %.4g', p), 'color', 'm', 'FontSize',10)
ylim([ -0.6 0.6])
set(gcf, 'Position',[2231,253,592,591]);




