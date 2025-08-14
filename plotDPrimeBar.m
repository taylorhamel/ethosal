function plotDPrimeBar(dpMatrix, subjects, trialTypes)

figure;
bar(dpMatrix);
xticks(1:length(subjects));
xticklabels(subjects);
legend(trialTypes, 'Location', 'bestoutside');
xlabel('Subject');
ylabel('d′');
title('d′ by Subject and Image Pair Type');
ylim([0 7]); 