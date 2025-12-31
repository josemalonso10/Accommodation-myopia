
close all; clear; clc;

load('DataForFigS6.mat')

subplot(131)

bar(1,nanmean(A_Emm), 'facecolor', 'none', 'barwidth', 0.4, 'edgecolor','k' ); hold on;
bar(2,nanmean(A_Myop), 'facecolor', 'none', 'barwidth', 0.4, 'edgecolor', 'g');
errorbar(1,[nanmean(A_Emm)],  nanstd(A_Emm)/sqrt(length(A_Emm)) , 'linewidth', 2, 'color', 'k');
errorbar(2,[nanmean(A_Myop)],  nanstd(A_Myop)/sqrt(length(A_Myop)) , 'linewidth', 2, 'color', 'g');
scatter(1,A_Emm, 'ko');
scatter(2,A_Myop, 'go');
ylabel('Phoria (deg)')
ylim([-18 18])
yticks(-18:6:18)
xticks([1 2])
text(0.5, -10, 'Eso', 'Rotation', 90)
text(0.5, 10, 'Exo', 'Rotation', 90)
xticklabels({'Emmetropes', '\color[rgb]{0 0.5 0}Myopes'});
p= ranksum(A_Emm, A_Myop);
text(1.2,10,['p: ', num2str(p,4)], 'color', 'm');

set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');
axis square
text(0.9,17.5, sprintf('E: %.4f ± %.4f',  nanmean(A_Emm)  ,nanstd(A_Emm)));
text(0.9,16, sprintf('M: %.4f ± %.4f',  nanmean(A_Myop)  ,nanstd(A_Myop)), 'color', [0 0.5 0]);

subplot(132)

scatter(B_xdata_Emm,B_ydata_Emm, 'o', 'filled', 'markerfacecolor', [0 0 0]); hold on;
scatter(B_xdata_Myop,B_ydata_Myop,  'o', 'filled', 'markerfacecolor', [0 0.5 0]); hold on;
x = [B_xdata_Emm, B_xdata_Myop]; y = [B_ydata_Emm, B_ydata_Myop];
[f, gof] = fit(x', (y)','poly1');
yFit = feval(f, x);
plot(x, yFit, 'color', [ 1 0 1], 'linestyle', '-', 'LineWidth',2)
[~,p] = corrcoef(x, y);
text(-18,5,sprintf('R^2 = %3f (p: %4g )', gof.rsquare, p(1,2)) )
text(-18, 11, '13 emmetropes \color[rgb]{0 0.5 0}21 myopes')
ylabel('Phoria (Tobii m2)')
xlabel('Phoria (Tobii m1)')
xlim([-20 10])
ylim([-20 10])
axis square
set(gca, 'linewidth', 2, 'tickdir', 'out', 'box', 'off', 'ticklength', [0.004 0.004])

subplot(133)

scatter(C_xdata_Emm, C_ydata_Emm, 'o', 'filled', 'markerfacecolor', [0 0 0]); hold on;
scatter(C_xdata_Myop, C_ydata_Myop, 'o', 'filled', 'markerfacecolor', [0 0.5 0]); hold on;
x = [C_xdata_Emm, C_xdata_Myop]; AllsubsPhoria = [C_ydata_Emm, C_ydata_Myop];

temp = find(isnan(AllsubsPhoria));
AllsubsPhoria(temp) = []; x(temp) = [];

[f, gof] = fit(x',AllsubsPhoria','poly1');
yFit = feval(f, x);
plot(x, yFit, 'color', [ 1 0 1], 'linestyle', '-', 'LineWidth',2)

[~,p] = corrcoef(AllsubsPhoria, x);
text(-15, 21, '11 emmetropes \color[rgb]{0 0.5 0}15 myopes')
text(-15,15,sprintf('R^2 = %3f (p: %4g )', gof.rsquare, p(1,2)) )
ylabel('Phoria (clinical)')
xlabel('Phoria (Tobii)')
xlim([-20 20])
ylim([-20 20])
axis square
set(gca, 'linewidth', 2, 'tickdir', 'out', 'box', 'off', 'ticklength', [0.004 0.004])


set(gcf, 'position', [2099,252,1542,417])