close all; clear; clc;
load('DataForFigS4A.mat')

subplot(121)
plot(Verg(1,:), Pup_dif(1,:), 'Color', [0 0 0], 'linewidth', 2, 'Marker','o'); hold on;
errorbar(Verg(1,:), Pup_dif(1,:),Pup_dif_err(1,:), 'color', [0 0 0], 'linestyle', 'none', 'linewidth', 2);
box off;
[r1,p1] = corrcoef(Verg(1,:), Pup_dif(1,:));
ylabel('Right - left difference in pupil diameter (mm)')
xlabel('Accommodative eye vergence (deg)')
[f,~] = fit(Verg(1,:)', Pup_dif(1,:)', 'poly1');
text(1, 0.08, sprintf('r: %.2f, ; p: %4g, n: 34', r1(1,2), p1(1,2)))
ylim([-0.1 0.1])
xlim([0 10])
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');

subplot(122)
load('DataForFigS4B.mat')
plot(Verg(1,:), Pup_dif(1,:), 'Color', [0 0 0], 'linewidth', 2, 'Marker','o'); hold on;
errorbar(Verg(1,:), Pup_dif(1,:),Pup_dif_err(1,:), 'color', [0 0 0], 'linestyle', 'none', 'linewidth', 2);
box off;
[r1,p1] = corrcoef(Verg(1,:), Pup_dif(1,:));
ylabel('Absolute (right - left) diff. in pupil diameter (mm)')
xlabel('Accommodative eye vergence (deg)')
[f,~] = fit(Verg(1,:)', Pup_dif(1,:)', 'poly1');
text(1, 0.18, sprintf('r: %.2f, ; p: %4g, n: 34', r1(1,2), p1(1,2)))
if p1(1,2) < 0.05
    text(2, 0.15, sprintf('f(x) = %.4g*x + %.4g', f.p1, f.p2))
end
ylim([0 0.2])
xlim([ 0 10])
set(gca,'tickdir','out', 'linewidth', 2, 'fontsize', 9, 'box', 'off');

set(gcf, 'position', [2343,460,798,310])