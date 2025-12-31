close all; clear; clc;
load('DataForFig4BE.mat');
%%
figure

subplot(211)
x_data = reshape(eVAvON, [], 1);
y_data = reshape(ePAvON, [], 1);
scatter(x_data,y_data,'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [1 0.6 0.6], 'linewidth', 2, 'sizedata', 20);hold on;

x_data = nanmean(eVAvON, 2);
y_data = nanmean(ePAvON, 2);
scatter(x_data,y_data,'o','MarkerFaceColor', 'none', 'MarkerEdgeColor', 'r', 'linewidth', 2);hold on;
[f,gof] = fit(x_data, y_data,'poly1');
[~,p] = corrcoef(x_data,y_data);
y_fit = feval(f, x_data);  % Evaluate fitted model at x_data
plot(x_data, y_fit, '-', 'LineWidth', 2, 'color',  [1 0 0]);  % Fitted line
title(sprintf('%d emmetropes\nR^2: %.2f \n p: %4g \ny = %.2fx + %.2f ', ...
    size(eVAvON,1),  gof.rsquare, p(1,2), f.p1, f.p2), 'Color', [1 0 0]);
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');

subplot(212)
x_data = reshape(mVAvON, [], 1);
y_data = reshape(mPAvON, [], 1);
scatter(x_data,y_data,'o', 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [1 0.6 0.6], 'linewidth', 2, 'sizedata', 20);hold on;

x_data = nanmean(mVAvON, 2);
y_data = nanmean(mPAvON, 2);
scatter(x_data,y_data,'o','MarkerFaceColor', 'none', 'MarkerEdgeColor', 'r', 'linewidth', 2);hold on;
[f,gof] = fit(x_data, y_data,'poly1');
[~,p] = corrcoef(x_data,y_data);
y_fit = feval(f, x_data);  % Evaluate fitted model at x_data
plot(x_data, y_fit, '-', 'LineWidth', 2, 'color',  [1 0 0]);  % Fitted line
title(sprintf('%d myopes\nR^2: %.2f \n p: %4g \ny = %.2fx + %.2f ', ...
    size(mVAvON,1),  gof.rsquare, p(1,2), f.p1, f.p2), 'Color', [1 0 0]);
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