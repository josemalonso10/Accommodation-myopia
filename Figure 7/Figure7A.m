close all; clear; clc;
load('DataFig7A.mat')
figure;

subplot(211);

scatter(Emm_blk, Emm_pup, 'MarkerEdgeColor', 'r', 'MarkerFaceColor', 'none');hold on;
[r,p] =     corrcoef(Emm_blk,Emm_pup);
y_fit = feval(fit(Emm_blk', Emm_pup', 'poly1'), Emm_blk);
plot(Emm_blk, y_fit, '-', 'LineWidth', 2, 'color','k');
f = fit(Emm_blk', Emm_pup', 'poly1');
text (0, 1.6, sprintf(' R^2: %.2f \n p: %.4g \n s: %.2f',r(1,2)*r(1,2),p(1,2), f.p1), 'fontsize', 8, 'color', 'r')
text (2, -0.2,  'EG')
title('Emmetrope')
xlim([0 2.2])
ylim([-0.4 1.6])
yticks(-0.4:0.4:1.6)
xlabel('Pupil constriction (mm)')
ylabel('Blink duration (s)')
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

subplot(212);
scatter(Myop_blk, Myop_pup, 'MarkerEdgeColor', 'r', 'MarkerFaceColor', 'none');hold on;
[r,p] =     corrcoef(Myop_blk,Myop_pup);
y_fit = feval(fit(Myop_blk', Myop_pup', 'poly1'), Myop_blk);
plot(Myop_blk, y_fit, '-', 'LineWidth', 2, 'color',[0 0.5 0]);
f = fit(Myop_blk', Myop_pup', 'poly1');
text (0, 1.6, sprintf(' R^2: %.2f \n p: %.4g \n s: %.2f',r(1,2)*r(1,2),p(1,2), f.p1), 'fontsize', 8, 'color', 'r')
text (2, -0.2,  'HR','color', [0 0.5 0])
title('Myope','color', [0 0.5 0])
xlim([0 2.2])
ylim([-0.4 1.6])
yticks(-0.4:0.4:1.6)
xlabel('Pupil constriction (mm)')
ylabel('Blink duration (s)')
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
