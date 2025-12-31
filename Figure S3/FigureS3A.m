close all; clear; clc;
load('DataFigS3A_i.mat')

subplot(121)
titles=[1,2,3,6,13,25,50,100];

plot(titles,  Myop_Amp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
plot(titles,  Myop_Amp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(titles, Myop_Amp(1,:),Myop_AmpErr(1,:), 'color', 'red', 'linestyle', 'none', 'linewidth', 2);
errorbar(titles, Myop_Amp(2,:),Myop_AmpErr(2,:), 'color', 'blue', 'linestyle', 'none', 'linewidth', 2);

ydata = Myop_Amp(1,:);
[x,~,~,~,xdata_fit,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 7.5, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'r');hold on;

ydata = Myop_Amp(2,:)';
[x,~,~,~,~,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 7, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'b');
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
ylim([0 8])
xlabel('Contrast (%)')
ylabel('Accommodative eye vergence (deg)')
xlim([-3 101])
xticks(titles)
xticklabels({'1','', '', '6','13','25','50','100'})
text(80, 1, 'RS', 'color', [0 0.5 0])

subplot(122)
load('DataFigS3A_ii.mat')
plot(titles,  Myop_Amp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
plot(titles,  Myop_Amp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(titles, Myop_Amp(1,:),Myop_AmpErr(1,:), 'color', 'red', 'linestyle', 'none', 'linewidth', 2);
errorbar(titles, Myop_Amp(2,:),Myop_AmpErr(2,:), 'color', 'blue', 'linestyle', 'none', 'linewidth', 2);

ydata = Myop_Amp(1,:);
[x,~,~,~,xdata_fit,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 7.5, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'r');hold on;

ydata = Myop_Amp(2,:)';
[x,~,~,~,~,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20,7, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'b');
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
ylim([0 8])
xlabel('Contrast (%)')
ylabel('Accommodative eye vergence (deg)')
xlim([-3 101])
xticks(titles)
xticklabels({'1','', '', '6','13','25','50','100'})
text(80, 1, 'SL', 'color', [0 0.5 0])

sgtitle('Myopes with refractive treatment (RS, SL)', 'color', [0 0.5 0])

set(gcf, 'position', [2161,272,1111,420])