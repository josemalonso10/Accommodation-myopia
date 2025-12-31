clc; close all; clear all

load('DataFig3bd.mat')
figure
titles=[1,2,3,6,13,25,50,100];
xdata_fit = 1:1:100;

subplot(231)

plot(titles,  Emm_Amp(1,:),  'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
plot(titles,  Emm_Amp(2,:),   'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(titles, Emm_Amp(1,:),Emm_AmpErr(1,:), 'color', 'r', 'linestyle', 'none', 'linewidth', 2);
errorbar(titles, Emm_Amp(2,:),Emm_AmpErr(2,:), 'color', 'b', 'linestyle', 'none', 'linewidth', 2);

ydata = Emm_Amp(1,:);
[x,~,~,~,~,ydata_fit,R1,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

plot(xdata_fit,ydata_fit,'r--', 'LineWidth', 1); hold on;
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 0.3, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'r');hold on;
text(80, 0.3, sprintf('R^2: %.2f', R1), 'FontSize', 12, 'Color', 'r');hold on;

ydata = Emm_Amp(2,:)';
[x,~,~,~,~,ydata_fit,R1,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

plot(xdata_fit,ydata_fit,'b--', 'LineWidth', 1); hold on;
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 0.1, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'b');
text(80, 0.1, sprintf('R^2: %.2f', R1), 'FontSize', 12, 'Color', 'b');hold on;
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2 )
xlabel('Contrast (%)')
ylabel('Norm. accommodative pupil constriction')
ylim([0 1.1])
xlim([-3 101])
xticks(titles)
xticklabels({'1','', '', '6','13','25','50','100'})

subplot(232)
bar([1,5],[nanmean(eON_1), nanmean(eON_100)], 'facecolor', 'none', 'barwidth', 0.2, 'edgecolor', 'r'); hold on;
bar([2,6],[nanmean(eOFF_1), nanmean(eOFF_100)], 'facecolor', 'none', 'barwidth', 0.2, 'edgecolor','b'); hold on;
scatter([1,5], [eON_1, eON_100], 'ro')
scatter([2,6], [eOFF_1, eOFF_100], 'bo')
errorbar([1;5],[nanmean(eON_1); nanmean(eON_100)],[eON_1err; eON_100err],'linestyle', 'none', 'linewidth', 2, 'color', 'r')
errorbar([2;6],[nanmean(eOFF_1); nanmean(eOFF_100)],[eOFF_1err; eOFF_100err],'linestyle', 'none', 'linewidth', 2, 'color', 'b')
xlim([0 7])
ylim([ 0 1.6])
ylabel('Accommodative pupil constriction (mm)')
xlabel('Contrast (%)')
xticks([1.5, 5.5])
xticklabels({'1%', '100%'})

plot([1,5], [1.3 1.3], 'r-', 'linewidth',2)
p = signrank(eON_1, eON_100);
text(2.5,1.35, sprintf('p: %.4g', p), 'color', 'r', 'FontSize',10)

plot([2,6], [1.56 1.56], 'b-', 'linewidth',2)
p = signrank(eOFF_1, eOFF_100);
text(3.5,1.6, sprintf('p: %.4g', p), 'color', 'b', 'FontSize',10)
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

subplot(233)
bar(1,nanmean(eON), 'facecolor', 'none', 'barwidth', 0.4, 'edgecolor','r' ); hold on;
bar(2,nanmean(eOFF), 'facecolor', 'none', 'barwidth', 0.4, 'edgecolor', 'b');
errorbar(1,[nanmean(eON)],  nanstd(eON)/sqrt(length(eON)) , 'linewidth', 2, 'color', 'r');
errorbar(2,[nanmean(eOFF)],  nanstd(eOFF)/sqrt(length(eOFF)) , 'linewidth', 2, 'color', 'b');
scatter(1,eON, 'r');
scatter(2,eOFF, 'b');
xticks([1 2])
xticklabels({'Lights', 'Darks'})

plot([1,2], [0.85 0.85], 'm-', 'linewidth',2)
p = signrank(eON, eOFF);

text(1.25,00.9, sprintf('p: %.4g', p), 'color', 'm', 'FontSize',10)
title(sprintf('Emmetrope average (n: %d)', size(eON,1)))
ylim([ 0 1])
ylabel('Norm. accommodative pupil constriction ')
xlabel('3-6% contrast')
yticks([0:0.2:1])
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

subplot(234)

plot(titles,  Myop_Amp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
plot(titles,  Myop_Amp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(titles, Myop_Amp(1,:),Myop_AmpErr(1,:), 'color', 'red', 'linestyle', 'none', 'linewidth', 2);
errorbar(titles, Myop_Amp(2,:),Myop_AmpErr(2,:), 'color', 'blue', 'linestyle', 'none', 'linewidth', 2);

ydata = Myop_Amp(1,:);
[x,~,~,~,~,ydata_fit,R1,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

plot(xdata_fit,ydata_fit,'r--', 'LineWidth', 1); hold on;
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 0.3, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'r');hold on;
text(80, 0.3, sprintf('R^2: %.2f', R1), 'FontSize', 12, 'Color', 'r');hold on;

ydata = Myop_Amp(2,:)';
[x,~,~,~,~,ydata_fit,R1,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

plot(xdata_fit,ydata_fit,'b--', 'LineWidth', 1); hold on;
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 0.1, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'b');
text(80, 0.1, sprintf('R^2: %.2f', R1), 'FontSize', 12, 'Color', 'b');hold on;
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
ylim([0 1.1])
xlabel('Contrast (%)')
ylabel('Norm. accommodative pupil constriction')
xlim([-3 101])
xticks(titles)
xticklabels({'1','', '', '6','13','25','50','100'})

subplot(235)
bar([1,5],[nanmean(mON_1), nanmean(mON_100)], 'facecolor', 'none', 'barwidth', 0.2, 'edgecolor', 'r'); hold on;
bar([2,6],[nanmean(mOFF_1), nanmean(mOFF_100)], 'facecolor', 'none', 'barwidth', 0.2, 'edgecolor','b'); hold on;
scatter([1,5], [mON_1, mON_100], 'ro')
scatter([2,6], [mOFF_1, mOFF_100], 'bo')
errorbar([1;5],[nanmean(mON_1); nanmean(mON_100)],[mON_1err; mON_100err],'linestyle', 'none', 'linewidth', 2, 'color', 'r')
errorbar([2;6],[nanmean(mOFF_1); nanmean(mOFF_100)],[mOFF_1err; mOFF_100err],'linestyle', 'none', 'linewidth', 2, 'color', 'b')
xlim([0 7])
ylim([ 0 1.6])
ylabel('Accommodative pupil constriction (mm)')
xlabel('Contrast (%)')
xticks([1.5, 5.5])
xticklabels({'1%', '100%'})

plot([1,5], [1.3 1.3], 'r-', 'linewidth',2)
p = signrank(mON_1, mON_100);
text(2.5,1.35, sprintf('p: %.4g', p), 'color', 'r', 'FontSize',10)

plot([2,6], [1.56 1.56], 'b-', 'linewidth',2)
p = signrank(mOFF_1, mOFF_100);
text(3.5,1.6, sprintf('p: %.4g', p), 'color', 'b', 'FontSize',10)
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0])

subplot(236)
bar(1,nanmean(mON), 'facecolor', 'none', 'barwidth', 0.4, 'edgecolor','r' ); hold on;
bar(2,nanmean(mOFF), 'facecolor', 'none', 'barwidth', 0.4, 'edgecolor', 'b');
errorbar(1,[nanmean(mON)],  nanstd(mON)/sqrt(length(mON)) , 'linewidth', 2, 'color', 'r');
errorbar(2,[nanmean(mOFF)],  nanstd(mOFF)/sqrt(length(mOFF)) , 'linewidth', 2, 'color', 'b');
scatter(1,mON, 'r');
scatter(2,mOFF, 'b');
xticks([1 2])
xticklabels({'Lights', 'Darks'})

plot([1,2], [0.85 0.85], 'm-', 'linewidth',2)
p = signrank(mON, mOFF);

text(1.25,00.9, sprintf('p: %.4g', p), 'color', 'm', 'FontSize',10)
title(sprintf('Myope average (n: %d)', size(mON,1)), 'color', [0 0.5 0])
ylabel('Norm. accommodative pupil constriction ')
xlabel('3-6% contrast')
ylim([ 0 1])
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');

set(gcf, 'Position', get(0, 'Screensize'));
