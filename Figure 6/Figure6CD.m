close all; clear; clc;
load('DataFig6CD.mat')

%%
subplot(3,5,[1:4,6:9])
y1 = Epp;
[~,~,~,~,xdata_fit,ydata_fit,R1] = FitNakaRushton_pupil(xdata,y1);
plot(xdata,y1,'ko');hold on
plot(xdata_fit,ydata_fit,'k-', 'LineWidth', 2);
text(16,3.8, sprintf('$R^2: %.4f$',R1), 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'k');hold on;

clear y1
y1 = Mpp;
[~,~,~,~,xdata_fit,ydata_fit,R1] = FitNakaRushton_pupil(xdata,y1);
plot(xdata,y1,'go');hold on
plot(xdata_fit,ydata_fit,'g-', 'LineWidth', 2);
text(16,3.23, sprintf('$R^2: %.4f$',R1), 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'g');hold on;
ylabel('Pupil diameter (mm)');
xlim([-0.2 20]);
ylim([2.8 4])
xlabel('Time (minutes)');

lme = fitlme(T, 'Response ~ Group * Time + (1|Subject)', 'FitMethod', 'ML');

tbl = anova(lme);

text(2,3.9,sprintf('p (group x time interaction): %.4g',tbl(4,5)))
%%
subplot(3,4,9)
TZ = -1:1/50:8;

plot(TZ, eComb(1,:), 'k-', 'LineWidth', 1.5); hold on;
plot(TZ, mComb(1,:), 'g-', 'LineWidth', 1.5);
plot([-1 8], [nanmean(eComb(1,:)) nanmean(eComb(1,:))], 'k--', 'LineWidth', 1.5); hold on;
plot([-1 8], [nanmean(mComb(1,:)) nanmean(mComb(1,:))], 'g--', 'LineWidth', 1.5); hold on;
title('<2.5 min', 'Fontsize', 12);

subplot(3,4,10)

plot(TZ, eComb(2,:), 'k-', 'LineWidth', 1.5); hold on;
plot(TZ, mComb(2,:), 'g-', 'LineWidth', 1.5);
plot([-1 8], [nanmean(eComb(2,:)) nanmean(eComb(2,:))], 'k--', 'LineWidth', 1.5); hold on;
plot([-1 8], [nanmean(mComb(2,:)) nanmean(mComb(2,:))], 'g--', 'LineWidth', 1.5); hold on;
title('2.5-5min', 'Fontsize', 12);

subplot(3,4,11)
plot(TZ,  eComb(3,:), 'k-', 'LineWidth', 1.5); hold on;
plot(TZ, mComb(3,:), 'g-', 'LineWidth', 1.5);
plot([-1 8], [nanmean( eComb(3,:)) nanmean(eComb(3,:))], 'k--', 'LineWidth', 1.5); hold on;
plot([-1 8], [nanmean(mComb(3,:)) nanmean(mComb(3,:))], 'g--', 'LineWidth', 1.5); hold on;
title(['5-10 min'], 'Fontsize', 12);

subplot(3,4,12)
plot(TZ, eComb(4,:), 'k-', 'LineWidth', 1.5); hold on;
plot(TZ, mComb(4,:), 'g-', 'LineWidth', 1.5);
plot([-1 8], [nanmean(eComb(4,:)) nanmean(eComb(4,:))], 'k--', 'LineWidth', 1.5); hold on;
plot([-1 8], [nanmean(mComb(4,:)) nanmean(mComb(4,:))], 'g--', 'LineWidth', 1.5); hold on;
title(['10-20 min'], 'Fontsize', 12);
set(findall(gcf, '-property', 'FontSize'), 'FontSize', 12);
%%
ax = findobj(gcf, 'Type', 'axes');
set(ax, 'TickDir', 'out', 'fontsize', 9, 'linewidth', 2, 'Box', 'off', 'TickLength', [0.01, 0.01]);
arrayfun(@(ax) ylim(ax, [2.5 4]), ax(1:4));
arrayfun(@(ax) xlim(ax, [-1 8]), ax(1:4));
arrayfun(@(ax) xlabel(ax, 'Time (seconds)'), ax(1:4));
arrayfun(@(ax) ylabel(ax, 'Pupil diameter (mm)'), ax(1:4));

set(gcf, 'position', [680,134,776,744])



