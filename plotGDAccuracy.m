function plotGDAccuracy(acc_matrix, subjects, types)
% plotGDAccuracy: Bar plot of Accuracy (%) for Attend-In and Attend-Out
% acc_matrix: subjects x trial types x attend (1=In, 2=Out)
% subjects: cell array of subject IDs
% types: cell array of trial type labels

attend_labels = {'AttendIn','AttendOut'};

for a = 1:2
    figure;
    bar(squeeze(acc_matrix(:,:,a)));
    xticks(1:length(subjects));
    xticklabels(subjects);
    ylabel('Accuracy (%)');
    legend(types, 'Location', 'bestoutside');
    title([attend_labels{a} ' Accuracy by Trial Type']);
    ylim([0 100]);
end

end