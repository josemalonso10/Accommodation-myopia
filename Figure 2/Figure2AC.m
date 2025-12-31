clc; close all; clear all

load('DataFig2ac.mat')
figure
TZ = -1:1/50:8;
titles=[1,2,3,6,13,25,50,100];
xdata_fit = 1:1:100;

for con = 1:8

    subplot(2,10,con)
    plot(TZ(40:250), Emm_x_ON(con,:), '-', 'Color', 'r', 'linewidth', 2); hold on;
    plot(TZ(40:250), Emm_x_OFF(con,:), '-', 'Color', 'b', 'linewidth', 2); hold on;
    title(['Contrast = ', num2str(titles(con)), '%']);

    subplot(2,10,con+10)
    plot(TZ(40:250), Myop_x_ON(con,:), '-', 'Color', 'r', 'linewidth', 2); hold on;
    plot(TZ(40:250), Myop_x_OFF(con,:), '-', 'Color', 'b', 'linewidth', 2); hold on;
    set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
end

subplot(2,10,[9 10])
ydata = Emm_Amp(1,:);
[x,~,~,~,~,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 5.5, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'r');hold on;

ydata = Emm_Amp(2,:);
[x,~,~,~,~,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];

text(20, 5, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'b');hold on;

plot(titles, Emm_Amp(1,:), '-', 'color', 'r', 'linewidth', 2, 'Marker','o'); hold on;%on pathway
plot(titles, Emm_Amp(2,:), '-', 'color', 'b', 'linewidth', 2, 'Marker','o');%off pathway
errorbar(titles,Emm_Amp(1,:),Emm_AmpErr(1,:), 'color', 'r', 'linewidth', 2,'linestyle', 'none');
errorbar(titles,Emm_Amp(2,:),Emm_AmpErr(2,:), 'color', 'b', 'linewidth', 2,'linestyle', 'none');
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');
title('Example emmetrope (SP)', 'fontsize', 10);

subplot(2,10,[19 20])
ydata = Myop_Amp(1,:);
[x,~,~,~,~,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 2.5, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'r');hold on;

ydata = Myop_Amp(2,:);
[x,~,~,~,~,ydata_fit,~,~] = FitNakaRushton_251202(titles,ydata);
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));

equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$n: %.2f$',  x(2))];
text(20, 2, equation_text, 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'b');hold on;
text(50, 1, 'HR (-2.25 D)', 'FontSize', 12, 'color', [0. 0.5 0]);

plot(titles, Myop_Amp(1,:), '-', 'color', 'r', 'linewidth', 2, 'Marker','o'); hold on;%on pathway
plot(titles, Myop_Amp(2,:), '-', 'color', 'b', 'linewidth', 2, 'Marker','o');%off pathway
errorbar(titles,Myop_Amp(1,:),Myop_AmpErr(1,:), 'color', 'r', 'linewidth', 2,'linestyle', 'none');
errorbar(titles,Myop_Amp(2,:),Myop_AmpErr(2,:), 'color', 'b', 'linewidth', 2,'linestyle', 'none');
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
title('Example myope (HR)', 'fontsize', 10, 'color', [0 0.5 0]);

set(gcf, 'Position', get(0, 'Screensize'));
ax = findobj(gcf, 'Type', 'axes');
set(ax,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');
arrayfun(@(ax) ylabel(ax,'Eye vergence angle (deg)'), ax)
arrayfun(@(ax) xlabel(ax,'Time (s)'), ax)
[ax.YLim ]=deal([2 10]);
[ax.XLim ]=deal([0.02 3.98]);

arrayfun(@(ax) ylim(ax,[0 6]), ax([1,2]))
arrayfun(@(ax) xlim(ax,[-3 101]), ax([1,2]))
arrayfun(@(ax)    xticks(ax,titles), ax([1 2]));
arrayfun(@(ax)    xticklabels(ax,{'1','', '', '','','25','50','100'}), ax([1 2]));
arrayfun(@(ax) xlabel(ax,'Contrast (%)'), ax([1,2]))
arrayfun(@(ax) ylabel(ax,'Accommodative eye vergence (deg)'), ax([1,2]))
