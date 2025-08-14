function plotAccuracyBar(accMatrix, subjects, trialTypes)

% Make grouped bar plot (all correct, completed trials combined)
figure;
bar(accMatrix); % rows = subjects, cols = trial types
xticks(1:length(subjects));
xticklabels(subjects);
legend(trialTypes, 'Location', 'bestoutside');
xlabel('Subject');
ylabel('Accuracy (%)');
title('Accuracy by Subject and Image Pair Type');
ylim([0 100]);





