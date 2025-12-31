close all; clear; clc
%%
load("DataFigS2.mat")
figure()

contrasts = [1,2,3,6,13,25,50,100];

subplot(3,4,1)

xdata = contrasts';
ydata = LCCombinedAmp(1,:)';
plot(contrasts,  LCCombinedAmp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, LCCombinedAmp(1,:),LCCombinedAmpErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
[x,~,~,~,xdata_fit,ydata_fit,R1,~] = FitNakaRushton_251202(xdata,ydata);
plot(xdata_fit,ydata_fit,'r--', 'LineWidth', 1)
LCONydata = ydata_fit;
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$R^2: %.2f$',  R1)];
text(1, 5.8, equation_text, 'FontSize', 8, 'Interpreter', 'latex', 'Color', 'r');hold on;

ydata = LCCombinedAmp(2,:)';
plot(contrasts,  LCCombinedAmp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, LCCombinedAmp(2,:),LCCombinedAmpErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
[x,~,~,~,xdata_fit,ydata_fit,R1,~] = FitNakaRushton_251202(xdata,ydata);
plot(xdata_fit,ydata_fit,'b--', 'LineWidth', 1)
LCOFFydata = ydata_fit;
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$R^2: %.2f$',  R1)];
text(1, 4.8, equation_text, 'FontSize', 8, 'Interpreter', 'latex', 'Color', 'b');hold on;

subplot(3,4,2)

ydata = MCCombinedAmp(1,:)';
plot(contrasts,  MCCombinedAmp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, MCCombinedAmp(1,:),MCCombinedAmpErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
[x,~,~,~,xdata_fit,ydata_fit,R1,~] = FitNakaRushton_251202(xdata,ydata);
plot(xdata_fit,ydata_fit,'r--', 'LineWidth', 1)
MCONydata = ydata_fit;
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$R^2: %.2f$',  R1)];
text(1, 5.8, equation_text, 'FontSize', 8, 'Interpreter', 'latex', 'Color', 'r');hold on;

ydata = MCCombinedAmp(2,:)';
plot(contrasts,  MCCombinedAmp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, MCCombinedAmp(2,:),MCCombinedAmpErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
[x,~,~,~,xdata_fit,ydata_fit,R1,~] = FitNakaRushton_251202(xdata,ydata);
plot(xdata_fit,ydata_fit,'b--', 'LineWidth', 1)
MCOFFydata = ydata_fit;
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$R^2: %.2f$',  R1)];
text(1, 4.8, equation_text, 'FontSize', 8, 'Interpreter', 'latex', 'Color', 'b');hold on;

subplot(3,4,3)

ydata = HCCombinedAmp(1,:)';
plot(contrasts,  HCCombinedAmp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, HCCombinedAmp(1,:),HCCombinedAmpErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
[x,~,~,~,xdata_fit,ydata_fit,R1,~] = FitNakaRushton_251202(xdata,ydata);
plot(xdata_fit,ydata_fit,'r--', 'LineWidth', 1)
HCONydata = ydata_fit;
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$R^2: %.2f$',  R1)];
text(1, 5.8, equation_text, 'FontSize', 8, 'Interpreter', 'latex', 'Color', 'r');hold on;

ydata = HCCombinedAmp(2,:)';
plot(contrasts,  HCCombinedAmp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, HCCombinedAmp(2,:),HCCombinedAmpErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
[x,~,~,~,xdata_fit,ydata_fit,R1,~] = FitNakaRushton_251202(xdata,ydata);
plot(xdata_fit,ydata_fit,'b--', 'LineWidth', 1)
HCOFFydata = ydata_fit;
y50 = max(ydata_fit) - ((max(ydata_fit) - min(ydata_fit))/2);
C50 = ((( y50/max(ydata) - x(4)) / x(1) ) .* x(3).^x(2) ./ ...
    (1 - ( (y50/max(ydata) - x(4)) / x(1) )) ).^(1/x(2));
equation_text = [sprintf('$C_{50} : %.2f$ , ', C50) sprintf('$R^2: %.2f$',  R1)];
text(20, 2.8, equation_text, 'FontSize', 8, 'Interpreter', 'latex', 'Color', 'b');hold on;
%%
subplot(344)

LCDifall = LCONydata - LCOFFydata;
nON = sum(~isnan(LCDifall)); % number of non-NaN values in each column of bON
LCDifErrall = nanstd(LCDifall)./sqrt(nON);

MCDifall = MCONydata - MCOFFydata;
nON = sum(~isnan(MCDifall)); % number of non-NaN values in each column of bON
MCDifErrall = nanstd(MCDifall)./sqrt(nON);

HCDifall = HCONydata - HCOFFydata;
nON = sum(~isnan(HCDifall)); % number of non-NaN values in each column of bON
HCDifErrall = nanstd(HCDifall)./sqrt(nON);

b=bar([nanmean(LCDifall), nanmean(MCDifall), nanmean(HCDifall)]); hold on;
errorbar([nanmean(LCDifall), nanmean(MCDifall), nanmean(HCDifall)], ...
    [LCDifErrall,MCDifErrall, HCDifErrall], 'k', 'linestyle', 'none');

b.FaceColor = 'flat';
for i = 1:numel(b.XData)
    if b.YData(i) < 0
        b.CData(i,:) = [0 0 1];
    else
        b.CData(i,:) = [1 0 0];
    end
end

%%

subplot(347)

plot(contrasts,  HR_amp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, HR_amp(1,:),HR_ampErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
text(20, 4, {'Range: 790 cd/m^2';' \color{red}Bg: 10 cd/m^2';' \color{blue}Bg: 800 cd/m^2'}, 'FontSize', 8);hold on;

plot(contrasts,  HR_amp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, HR_amp(2,:),HR_ampErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
text(20, 1, 'n: 10 trials', 'FontSize', 8);hold on;
title('Range/Bg: 1.95')

subplot(346)
plot(contrasts,  LR_amp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, LR_amp(1,:),LR_ampErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
text(20, 2, {'Range: 90 cd/m^2';' \color{red}Bg: 10 cd/m^2';' \color{blue}Bg: 100 cd/m^2'}, 'FontSize', 8);hold on;

plot(contrasts,  LR_amp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, LR_amp(2,:),LR_ampErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
text(20, 1, 'n: 10 trials', 'FontSize', 8);hold on;
title('Range/Bg: 1.64')

subplot(345)
plot(contrasts,  MR_amp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, MR_amp(1,:),MR_ampErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
text(20, 6, {'Range: 400 cd/m^2';' \color{red}Bg: 400 cd/m^2';' \color{blue}Bg: 400 cd/m^2'}, 'FontSize', 8);hold on;

plot(contrasts,  MR_amp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, MR_amp(2,:),MR_ampErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
text(20, 1, 'n: 60 trials', 'FontSize', 8);hold on;
title('Range/Bg: 1')
%%
subplot(348)

b=bar([nanmean(MRDifall_v), nanmean(LRDifall_v), nanmean(HRDifall_v)], 'r'); hold on;
errorbar([nanmean(MRDifall_v), nanmean(LRDifall_v), nanmean(HRDifall_v)], ...
    [MRDifferr_v,LRDifferr_v, HRDifferr_v], 'k', 'linestyle', 'none');
%% for figureS2ef

subplot(3,4,11)
plot(contrasts,  HRCombinedAmp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, HRCombinedAmp(1,:),HRCombinedAmpErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
text(50, 0.2, {'Range: 790 cd/m^2';' \color{red}Bg: 10 cd/m^2';' \color{blue}Bg: 800 cd/m^2'}, 'FontSize', 8);hold on;

plot(contrasts,  HRCombinedAmp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, HRCombinedAmp(2,:),HRCombinedAmpErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
text(20, 0.1, 'n: 20 trials', 'FontSize', 8);hold on;
title('Range/Bg: 1.95')

subplot(3,4,10)
plot(contrasts,  LRCombinedAmp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, LRCombinedAmp(1,:),LRCombinedAmpErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
text(20, 0.8, {'Range: 90 cd/m^2';' \color{red}Bg: 10 cd/m^2';' \color{blue}Bg: 100 cd/m^2'}, 'FontSize', 8);hold on;

plot(contrasts,  LRCombinedAmp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, LRCombinedAmp(2,:),LRCombinedAmpErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
text(20, 0.1, 'n: 20 trials', 'FontSize', 8);hold on;
title('Range/Bg: 1.64')

subplot(349)
plot(contrasts,  MRCombinedAmp(1,:), 'Color', 'r', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, MRCombinedAmp(1,:),MRCombinedAmpErr(1,:), 'Color', 'r', 'linewidth', 2, 'linestyle', 'none');
text(20, 0.8, {'Range: 400 cd/m^2';' \color{red}Bg: 400 cd/m^2';' \color{blue}Bg: 400 cd/m^2'}, 'FontSize', 8);hold on;

plot(contrasts,  MRCombinedAmp(2,:), 'Color', 'b', 'linewidth', 2, 'Marker','o'); hold on;
errorbar(contrasts, MRCombinedAmp(2,:),MRCombinedAmpErr(2,:), 'Color', 'b', 'linewidth', 2, 'linestyle', 'none');
text(20, 0.1, 'n: 120 trials', 'FontSize', 8);hold on;
title('Range/Bg: 1')

subplot(3,4,12)

b=bar([nanmean(MRDifall_p), nanmean(LRDifall_p), nanmean(HRDifall_p)]); hold on;
errorbar([nanmean(MRDifall_p), nanmean(LRDifall_p), nanmean(HRDifall_p)], ...
    [MRDifErrall_p,LRDifErrall_p, HRDifErrall_p], 'k', 'linestyle', 'none');

b.FaceColor = 'flat';
for i = 1:numel(b.XData)
    if b.YData(i) < 0
        b.CData(i,:) = [0 0 1];
    else
        b.CData(i,:) = [1 0 0];
    end
end

set(gcf, 'position',  get(0,'ScreenSize'))

ax = findall(0, 'type', 'axes');
set(ax, 'TickDir', 'out', 'fontsize', 9, 'linewidth', 2, 'Box', 'off', 'TickLength', [0.002, 0.002]);
arrayfun(@(ax) xlim(ax,[-3 101]), ax([2,3,4,6,7,8,10,11,12]))
arrayfun(@(ax) ylim(ax,[0 1]), ax([2,3,4,5]))
arrayfun(@(ax) ylim(ax,[0 8]), ax([6,7,8]))
arrayfun(@(ax) ylim(ax,[0 6]), ax([10,11,12]))
arrayfun(@(ax) ylim(ax,[-0.5 0.5]), ax([9]))
arrayfun(@(ax) ylim(ax,[0 0.4]), ax([1]))
arrayfun(@(ax) xticks(ax,[1 25 50 100]), ax([2,3,4,6,7,8,10,11,12]))
arrayfun(@(ax) xlabel(ax,'Contrasts (%)'), ax([2,3,4,6,7,8,10,11,12]))
arrayfun(@(ax) xlabel(ax,'Range/Background'), ax([1,5]))
arrayfun(@(ax) xlabel(ax,'Optical defocus (D)'), ax([9]))
arrayfun(@(ax) ylabel(ax,'Accommodative eye vergence (deg)'), ax([6,7,8,10,11,12]))
arrayfun(@(ax) ylabel(ax,'Acc. pupil constriction (mm)'), ax([2,3,4]))
arrayfun(@(ax) ylabel(ax,'\color{red}ON - \color{blue}OFF \color{black}acc. eye vergence'), ax([5,9]))
arrayfun(@(ax) ylabel(ax,'\color{red}ON - \color{blue}OFF \color{black}acc. pupil constriction'), ax([1]))
arrayfun(@(ax) xticklabels(ax,{'-2', '-3.5', '-5'}), ax([9]))
arrayfun(@(ax) xticklabels(ax,{'1', '1.64', '1.95'}), ax([1,5]))




