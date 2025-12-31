close all; clear; clc; 
load('DataForFig5D.mat')
figure
scatter(A_E, B_E, 'filled', 'ko'); hold on;
scatter(A_M, B_M, 'filled', 'markerfacecolor', [0 0.5 0]); hold on;

[f, gof] = fit([A_E; A_M], [B_E; B_M],'poly1');
yFit = feval(f, [A_E; A_M]);
plot([A_E; A_M], yFit, 'color', [ 1 0 1], 'linestyle', '-', 'LineWidth',2)
[~,p] = (corrcoef([A_E; A_M], [B_E; B_M]));
title(sprintf('y = %.2f x + %.2f \n R^2 = %3g ',  f.p1, f.p2, gof.rsquare), 'color', [ 1 0 1] )
ylabel('Eye vergence at 100% contrast (deg)')
xlabel('Baseline eye vergence (deg)')
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');
axis square 
xlim([ 0 30])
ylim([ 0 30])
text(2,26, {'Emmetropes'; '\color{green}Myopes'})

set(gcf, 'Position',[2705,268,508,476]);


