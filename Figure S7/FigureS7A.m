close all; clear; clc
load('DataForFigS7A.mat')

figure

str = {'SP', 'UM', 'RS', 'AT'}; 
for i = 1:4
    subplot(2,2,i)
    xdata = Time(i,:); y1 = Verg(i,:);

    [~,~,~,~,xdata_fit,ydata_fit,R1] = FitNakaRushton_verg(xdata,y1);
    if i > 2
        plot(xdata,y1,'go');hold on
        plot(xdata_fit,ydata_fit,'g-', 'LineWidth', 2);
    else
        plot(xdata,y1,'ko');hold on
        plot(xdata_fit,ydata_fit,'k-', 'LineWidth', 2);
    end
    title(str{i})
    text(1,12.5, sprintf('$R^2: %.4f$',R1), 'FontSize', 12, 'Interpreter', 'latex', 'Color', 'k');hold on;
end

ax = findobj(gcf, 'Type', 'axes');
set(ax, 'TickDir', 'out', 'fontsize', 9, 'linewidth', 2, 'Box', 'off', 'TickLength', [0.01, 0.01]);
arrayfun(@(ax) ylim(ax, [2 14]), ax);
arrayfun(@(ax) xlim(ax, [0 20]), ax);
arrayfun(@(ax) xlabel(ax, 'Time (minutes)'), ax);
arrayfun(@(ax) ylabel(ax, 'Eye vergence (deg)'), ax);
