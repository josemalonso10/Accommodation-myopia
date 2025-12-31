% clc; clear all; close all;
load('DataForFig4AD.mat')

%%
figure
tiledlayout(2,3)   % 2 rows (E top, M bottom), 3 columns

for sub = 1:3
    nexttile
    x_data = [eVAvON(sub,:)];
    y_data = [ePAvON(sub,:)];
    scatter(x_data,y_data,'ro');hold on;
    [f,gof] = fit(x_data', y_data','poly1');
    [~,p] = corrcoef(x_data,y_data);
    y_fit = feval(f, x_data);  % Evaluate fitted model at x_data
    plot(x_data, y_fit, '-', 'LineWidth', 2, 'color',  [1 0 0]);  % Fitted line

        title(sprintf('%s \nR^2: %.2f\n p: %e \n s: %.2f', ...
        EmmStr{sub}, gof.rsquare, p(1,2), f.p1),...
        'Color', [1 0 0]);
    set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');
end

for sub = 1:3
    nexttile
    x_data = [ mVAvON(sub,:)];
    y_data = [ mPAvON(sub,:)];
    scatter(x_data,y_data,'ro');hold on;
    [f,gof] = fit(x_data', y_data','poly1');
    [~,p] = corrcoef(x_data, y_data);
    y_fit = feval(f, x_data);  % Evaluate fitted model at x_data
    plot(x_data, y_fit, '-', 'LineWidth', 2, 'color',  [1 0 0]);  % Fitted line

    title(sprintf('%s \nR^2: %.2f\n p: %e \n s: %.2f', ...
        MyopStr{sub}, gof.rsquare, p(1,2), f.p1),...
        'Color', [1 0 0]);
    set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
end


ax = findobj(gcf, 'Type', 'axes');

arrayfun(@(ax) xlim(ax,[-0.25 20]), ax)
arrayfun(@(ax) ylim(ax,[-0.25 1.5]), ax)
arrayfun(@(ax) axis(ax, 'square'), ax)
arrayfun(@(ax) xlabel(ax,'Accommodative eye vergence (deg)'), ax)
arrayfun(@(ax) ylabel(ax,'Accommodative pupil constriction (mm)'), ax)
arrayfun(@(ax) xticks(ax,[0:10:20]), ax)
arrayfun(@(ax) yticks(ax,[0:0.5:1.5]), ax)

set(gcf, 'Position',  [2006,133,975,630]);