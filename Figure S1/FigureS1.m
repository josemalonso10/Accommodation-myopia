clc; close all; clear all

load('DataFigS1.mat')
figure

for size = 1:8

    subplot(2,10,size)
    plot(TZ, Verg_x_ON(size,:), 'r-', 'linewidth', 2);hold on;
    plot(TZ, Verg_x_OFF(size,:), 'b-', 'linewidth', 2);hold on;
    title([ num2str(sizes(size)), 'deg']);
    set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

    subplot(2,10,size+10)
    plot(TZ, Pup_x_ON(size,:), 'r-', 'linewidth', 2);hold on;
    plot(TZ, Pup_x_OFF(size,:), 'b-', 'linewidth', 2);hold on;
    set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)
end

subplot(2,10, [9 10])
errorbar(sizes, Amp_v(1,:),Err_v(1,:),  'ro-', 'LineWidth',2);hold on;
errorbar(sizes, Amp_v(2,:),Err_v(2,:), 'bo-', 'LineWidth',2);
title(' UM')
text(3.2, 2, 'n = 80')
xlim([0 4.6])
ylim([2 8])
xlabel('Stimulus size (deg)')
ylabel('Accommodative eye vergence (deg)')
set(gca, 'tickdir', 'out', 'box', 'off', 'linewidth', 2)

subplot(2,10,[ 19 20])
errorbar(sizes, Amp_p(1,:),Err_p(1,:),  'ro-', 'LineWidth',2);hold on;
errorbar(sizes, Amp_p(2,:),Err_p(2,:),  'bo-', 'LineWidth',2);hold on;
title('UM')
text(3.2, 0.1, 'n = 160')

ax = findall(0, 'type', 'axes');
set(ax, 'Box', 'off', 'Visible', 'on', 'LineWidth', 2, 'TickDir', 'out', 'TickLength', [0.002, 0.002], 'fontsize', 8);
[ax.XLim ]=deal([-0.02 3.98]);
arrayfun(@(a) set(a.XLabel, 'String', 'Time (s)'), ax);
arrayfun(@(a) set(a.YLabel, 'String', 'Pupil diameter (mm)'), ax([1:2:18]));
arrayfun(@(a) set(a.YLabel, 'String', 'Eye vergence angle (deg)'), ax([2:2:18]));
arrayfun(@(a) set(a.XLabel, 'String', 'Stimulus size (deg)'), ax([1 2 ]));
arrayfun(@(a) set(a.YLabel, 'String', 'Accommodative pupil constriction (mm)'), ax([1]));
arrayfun(@(a) set(a.YLabel, 'String', 'Accommodative eye vergence (deg)'), ax([2]));
arrayfun(@(ax) xlim(ax,[0 4.6]), ax([1 2] ))
arrayfun(@(ax) xticks(ax,  sizes), ax([1 2]));
arrayfun(@(ax) xticklabels(ax,  {'0.3', '', '', '', '1.41', '2.07', '3.06', '4.5'}), ax([1 2] ));

[ax(1:2:18).YTick] = deal(-2:0.2:3.4);
[ax(2:2:18).YTick] = deal(-2:2:16);

arrayfun(@(ax) ylim(ax,[2 3.4]), ax([1:2:18] ))
arrayfun(@(ax) ylim(ax,[0 0.8]), ax([1] ))
arrayfun(@(ax) ylim(ax,[0 12]), ax([2:2:18]))
arrayfun(@(ax) ylim(ax,[2 8]), ax([2] ))

% sgtitle({'Size tuning for accommodative pupil constriction'; ['p values for ', '\color{red}', ' ON ', '\color{black}' , ' - ', '\color{blue}', ' OFF']})
set(gcf, 'Position',[ 2008,379,1305,576]);
