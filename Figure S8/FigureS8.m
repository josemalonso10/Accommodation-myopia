clear all; close all;clc; 
load('DataForFigS8.mat')

subplot(1,2,1)
ste = arrayfun(@(ee) nanstd(vertcat(y_data_seg{7:8, ee}))/sqrt(length(vertcat(y_data_seg{7:8, ee}))), 1:6);
emm = nanmean(final_results{1}(7:8,1:6));% emmetropic at contrast 50-100%
errorbar(nanmean(Av_bin_centers(7:8,1:6)),emm,ste,'k-o');hold on;
title('Emmetropes')

subplot(1,2,2)
ste = arrayfun(@(ee) nanstd(vertcat(Myop_y_data_seg{7:8, ee}))/sqrt(length(vertcat(Myop_y_data_seg{7:8, ee}))), 1:6);
my = nanmean(final_results{2}(7:8,1:6)); % myopic at contrast 50-100%
errorbar(nanmean(Av_bin_centers(7:8,1:6)),my,ste,'k-o');hold on;
ylim([0 1])
title('Myopes')

E_pup = nanmean(final_results{1}(7:8,1:6));% emmetropic at contrast 50-100%
M_pup = nanmean(final_results{2}(7:8,1:6));% emmetropic at contrast 50-100%
Blink_bin = nanmean(Av_bin_centers(7:8,1:6)); 

MPupCons=M_pup(1:5); 
EPupCons=E_pup(1:5); 
EMblinkDur=Blink_bin(1:5);
BlinkDur=0.2:0.1:1.8;

ACCexpgain=-0.18;
ACCbas=0.55;
ONexpgain=1;
ONmultgain=0.75;
ONbas=1.3;

ONblinkdur=BlinkDur-ONbas; ONblinkdur(ONblinkdur<0)=0; 

ACCresp=(BlinkDur.^ACCexpgain)-ACCbas;
ONresp=(ONmultgain*ONblinkdur.^ONexpgain);
BlinkPupil=ACCresp+ONresp;

subplot(121)
plot(BlinkDur,BlinkPupil,'k.-'); hold on;
plot(BlinkDur,ACCresp,'g-'); 
plot(BlinkDur,ONresp,'r'); 
xlabel('Blink duration (sec)');
ylabel('Pupil constriction (mm)');
xlim([0 2]);
ylim([-0.05 1]);
text(0.1, 0.95, ...
    ['Light pupil constriction (Lp) = ', num2str(ONmultgain), ...
     ' x {for x > ', num2str(ONbas), '}'], ...
    'Color','r', 'Interpreter','none');
text(0.1, 1, sprintf('$Accommodative pupil constriction (Ap) = x ^{%.2f} - %.2f$', ACCexpgain, ACCbas), 'Interpreter','latex', 'color', 'g')
text(0.1, 0.9, 'Pupil constriction = Ap + Lp')

set(gca, 'TickDir', 'out', 'fontsize', 9, 'linewidth', 2, 'Box', 'off', 'TickLength', [0.01, 0.01]);

ACCexpgain=-0.07;
ACCbas=0.44;
ONexpgain=0;
ONmultgain=0;
ONbas=0;

ONblinkdur=BlinkDur-ONbas; ONblinkdur(ONblinkdur<0)=0; 

ACCresp=(BlinkDur.^ACCexpgain)-ACCbas;
ONresp=(ONmultgain*ONblinkdur.^ONexpgain);
BlinkPupil=ACCresp+ONresp;

subplot(122)

plot(BlinkDur,BlinkPupil,'k.-'); hold on;
plot(BlinkDur,ACCresp,'g'); 
plot(BlinkDur,ONresp,'r'); 
xlabel('Blink duration (sec)');
ylabel('Pupil constriction (mm)');
xlim([0 2]);
ylim([-0.05 1]);
text(0.1, 1, sprintf('$Accommodative pupil constriction (Ap) = x ^{%.2f} - %.2f$', ACCexpgain, ACCbas), 'Interpreter','latex', 'color', 'g')
text(0.1, 0.95, sprintf('Light pupil constriction (Lp) = %.2f x ', ONmultgain), 'color', 'r') 
text(0.1, 0.9, 'Pupil constriction = Ap + Lp')

set(gca, 'TickDir', 'out', 'fontsize', 9, 'linewidth', 2, 'Box', 'off', 'TickLength', [0.01, 0.01]);

set(gcf, 'position', [2165,415,1308,420])