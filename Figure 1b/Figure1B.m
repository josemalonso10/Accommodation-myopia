close all; clear; clc;
% loading data
load('DataForFig1B.mat')

subplot(3,4,10)

h2=plot(-x{1,1},y{1,1},'.', 'color', [1 0.5 0]); hold on; %RE as orange color code
xlim([-9 5]);
xticks(-10:2:6);
xticklabels({'10T'; '8T';'6T';'4T';'2T';'0'; '2N';'4N'});
ylim([0 14]);
xlabel('Horizontal gaze (deg.)');
ylabel('Vertical gaze (deg.)');
title('RE');
axis square
set(gca, 'XTick', xticks, 'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');

subplot(3,4,11)
h1=plot(-x{2,1},y{2,1}, '.','color','k'); hold on; %LE as black color code
xlim([-14 0]);
xticks(-14:2:8);
xticklabels({'14T';'12T';'10T';'8T';'6T';'4T';'2T';'0'});
ylim([0 14]);
xlabel('Horizontal gaze (deg.)');
ylabel('Vertical gaze (deg.)');
title('LE ');
axis square
set(gca, 'XTick', xticks, 'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');

subplot(3,2, [1 2])

imshow(Upper_panel); hold on;
annotation('textbox',[0.38,0.9,0.2,0.03] ,'String','Fixating eye (right)','FitBoxToText','on', 'color', [1 0.5 0], 'BackgroundColor', [1 1 1],'fontsize', 8);
annotation('textbox',[0.55,0.9,0.2,0.03] ,'String','Occluded eye (left)','FitBoxToText','on', 'color', [0 0 0], 'BackgroundColor', [1 1 1],'fontsize', 8);

subplot(3,2, [3 4])
imshow(Mid_panel)
annotation('textbox',[0.38,0.6,0.2,0.03] ,'String','Fixating eye (right)','FitBoxToText','on', 'color', [1 0.5 0], 'BackgroundColor', [1 1 1],'fontsize', 8);
annotation('textbox',[0.55,0.6,0.2,0.03] ,'String','Occluded eye (left)','FitBoxToText','on', 'color', [0 0 0], 'BackgroundColor', [1 1 1],'fontsize', 8);


set(gcf, 'Position', [680,86,1060,792]);
