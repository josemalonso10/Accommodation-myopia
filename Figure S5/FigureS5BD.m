close all; clear; clc;
load('DataForFigS5BD.mat');
%%
figure

subplot(211)
x_data = reshape(eVAvOFF, [], 1);
y_data = reshape(ePAvOFF, [], 1);
scatter(x_data,y_data,'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.6 0.6 1], 'linewidth', 2, 'sizedata', 20);hold on;

x_data = nanmean(eVAvOFF, 2);
y_data = nanmean(ePAvOFF, 2);
scatter(x_data,y_data,'o','MarkerFaceColor', 'none', 'MarkerEdgeColor', 'b', 'linewidth', 2);hold on;
[f,gof] = fit(x_data, y_data,'poly1');
[~,p] = corrcoef(x_data,y_data);
y_fit = feval(f, x_data);  % Evaluate fitted model at x_data
plot(x_data, y_fit, '-', 'LineWidth', 2, 'color', 'b');  % Fitted line
title(sprintf('%d emmetropes\nR^2: %.2f \n p: %4g \ny = %.2fx + %.2f ', ...
    size(eVAvOFF,1),  gof.rsquare, p(1,2), f.p1, f.p2), 'Color', 'b');
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');

subplot(212)
x_data = reshape(mVAvOFF, [], 1);
y_data = reshape(mPAvOFF, [], 1);
scatter(x_data,y_data,'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.6 0.6 1], 'linewidth', 2, 'sizedata', 20);hold on;

x_data = nanmean(mVAvOFF, 2);
y_data = nanmean(mPAvOFF, 2);
scatter(x_data,y_data,'o','MarkerFaceColor', 'none', 'MarkerEdgeColor', 'b', 'linewidth', 2);hold on;
[f,gof] = fit(x_data, y_data,'poly1');
[~,p] = corrcoef(x_data,y_data);
y_fit = feval(f, x_data);  % Evaluate fitted model at x_data
plot(x_data, y_fit, '-', 'LineWidth', 2, 'color',  'b');  % Fitted line
title(sprintf('%d myopes\nR^2: %.2f \n p: %4g \ny = %.2fx + %.2f ', ...
    size(mVAvOFF,1),  gof.rsquare, p(1,2), f.p1, f.p2), 'Color', 'b');
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');


ax = findobj(gcf, 'Type', 'axes');
arrayfun(@(ax) xlim(ax,[-0.25 20]), ax)
arrayfun(@(ax) ylim(ax,[-0.25 1.5]), ax)
arrayfun(@(ax) axis(ax, 'square'), ax)
arrayfun(@(ax) xlabel(ax,'Accommodative eye vergence (deg)'), ax)
arrayfun(@(ax) ylabel(ax,'Accommodative pupil constriction (mm)'), ax)
arrayfun(@(ax) xticks(ax,[0:10:20]), ax)
arrayfun(@(ax) yticks(ax,[0:0.5:1.5]), ax)

set(gcf, 'Position', [2015,156,335,644]);