close all; clear; clc
%%
load('DataFigS4CD.mat')
TZ = -1:1/50:8;

figure()
for subject = 2 % 1for AP and 2 for MF

    titles=[1,2,3,6,13,25,50,100];

    for con = 1:8

        subplot(2,10, con)

        PupONG = [AllSubs(subject).Pupil.P.ON_RPG{1,con}] ;
        PupOFFG = [AllSubs(subject).Pupil.P.OFF_RPG{1,con}] ;

        meanPupONG = mean(PupONG, 1, 'omitnan');
        meanPupOFFG = mean(PupOFFG, 1, 'omitnan');
        firstNonNan_ONG = meanPupONG(~isnan(meanPupONG));
        firsNonNan_OFFG = meanPupOFFG(~isnan(meanPupOFFG));
        differenceG = firsNonNan_OFFG(1, 1) - firstNonNan_ONG(1,1);
        normVergONG = meanPupONG + differenceG;

        plot(TZ, normVergONG, '-', 'Color', 'r', 'linewidth', 2); hold on;
        plot(TZ, mean(PupOFFG, 1, 'omitnan'), '-', 'Color', 'b', 'linewidth', 2); hold on;

        title({['Contrast = ', num2str(titles(con)), '%']});

        ylabel('Pupil diameter in fixating eye (mm)', 'color', [1 0.5 0]);
        xlabel('Time (s)');
        xlim([-1 9])
        xticks([0 2 4 6 8])
        set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');


        subplot(2,10,con+10)
        PupONG = [AllSubs(subject).Pupil.P.ON_LPG{1,con}] ;
        PupOFFG = [AllSubs(subject).Pupil.P.OFF_LPG{1,con}] ;

        meanPupONG = mean(PupONG, 1, 'omitnan');
        meanPupOFFG = mean(PupOFFG, 1, 'omitnan');
        firstNonNan_ONG = meanPupONG(~isnan(meanPupONG));
        firsNonNan_OFFG = meanPupOFFG(~isnan(meanPupOFFG));
        differenceG = firsNonNan_OFFG(1, 1) - firstNonNan_ONG(1,1);
        normVergONG = meanPupONG + differenceG;

        plot(TZ, normVergONG, '-', 'Color', 'r', 'linewidth', 2); hold on;
        plot(TZ, mean(PupOFFG, 1, 'omitnan'), '-', 'Color', 'b', 'linewidth', 2); hold on;

        title({['Contrast = ', num2str(titles(con)), '%']});

        ylabel('Pupil diameter in occluded eye (mm)');
        xlabel('Time (s)');
        ylim([nanmin(AllSubs(subject).Pupil.LeftP)  nanmax(AllSubs(subject).Pupil.LeftP)]);
        xlim([-1 9])
        xticks([0 2 4 6 8])
        set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
    end

    subplot(2,10, [9 10])

    plot(titles, AllSubs(subject).PupSegG.Amp_RPG(1,:), '-', 'color', 'r', 'linewidth', 2, 'Marker','o'); hold on;%on pathway
    plot(titles, AllSubs(subject).PupSegG.Amp_RPG(2,:), '-', 'color', 'b', 'linewidth', 2, 'Marker','o');%off pathway
    eON = errorbar(titles,AllSubs(subject).PupSegG.Amp_RPG(1,:),AllSubs(subject).PupSegG.Amp_ErrRPG(1,:), 'color', 'r', 'linewidth', 2,'linestyle', 'none');
    eOFF = errorbar(titles,AllSubs(subject).PupSegG.Amp_RPG(2,:),AllSubs(subject).PupSegG.Amp_ErrRPG(2,:), 'color', 'b', 'linewidth', 2,'linestyle', 'none');
    set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
    text(80, 0.1, 'MF (-6.25 D)', 'color',  [0 0.5 0])
    ylabel('Acc. pupil constriction in fixating eye (mm.)', 'color', [1 0.5 0]);
    xlabel('Stimulus contrast (%)');
    xticks([1 6 13 50 100])
    xlim([-3 101]);
    xticklabels({'1','6','13','50','100'});

    subplot(2,10,[19 20])
    plot(titles, AllSubs(subject).PupSegG.Amp_LPG(1,:), '-', 'color', 'r', 'linewidth', 2, 'Marker','o'); hold on;%on pathway
    plot(titles, AllSubs(subject).PupSegG.Amp_LPG(2,:), '-', 'color', 'b', 'linewidth', 2, 'Marker','o');%off pathway
    eON = errorbar(titles,AllSubs(subject).PupSegG.Amp_LPG(1,:),AllSubs(subject).PupSegG.Amp_ErrLPG(1,:), 'color', 'r', 'linewidth', 2,'linestyle', 'none');
    eOFF = errorbar(titles,AllSubs(subject).PupSegG.Amp_LPG(2,:),AllSubs(subject).PupSegG.Amp_ErrLPG(2,:), 'color', 'b', 'linewidth', 2,'linestyle', 'none');
    set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'xColor', [0 0.5 0], 'ycolor', [0 0.5 0], 'box', 'off');
    text(80, 0.1, 'MF (-6.25 D)', 'color',  [0 0.5 0])
    ylabel('Acc. pupil constriction in occluded eye (mm.)');
    xlabel('Stimulus contrast (%)');
    xticks([1 6 13 50 100])
    xlim([-3 101]);
    xticklabels({'1','6','13','50','100'});

    sgtitle(['Myope ( ', AllSubs(subject).stringname(9:10), ')'], 'color', [0 0.5 0]);

    ax = findobj(gcf, 'Type', 'axes');
    [ax.YLim ]=deal([1.8 3.4]);
    arrayfun(@(ax) ylim(ax,[0 0.8]), ax([1 2]))

    arrayfun(@(ax) xlim(ax,[0 8]), ax)
    arrayfun(@(ax) xlim(ax,[-3 101]), ax([1 2]))
    set(gcf, 'Position', get(0, 'Screensize'));
end
