function plotGDDprime(dp_matrix, subjects, types)
% plotGDDprime: Bar plot of d' for Attend-In and Attend-Out
% dp_matrix: subjects x trial types x attend (1=In, 2=Out)
% subjects: cell array of subject IDs
% types: cell array of trial type labels

attend_labels = {'AttendIn','AttendOut'};

for a = 1:2
    figure;
    bar(squeeze(dp_matrix(:,:,a)));
    xticks(1:length(subjects));
    xticklabels(subjects);
    ylabel('d''');
    legend(types, 'Location', 'bestoutside');
    title([attend_labels{a} ' d'' by Trial Type']);
    ylim([0 7]);
end

end

%% Subfunctions
function [hit, miss, cr, fa] = classifyOutcomes(isChange, saidChange)
    hit  = isChange & saidChange;
    miss = isChange & ~saidChange;
    cr   = ~isChange & ~saidChange;
    fa   = ~isChange & saidChange;
end

function dp = bounded_dprime(hit_rate, fa_rate)
    epsilon = 1e-5;
    hit_rate = max(min(hit_rate, 1 - epsilon), epsilon);
    fa_rate = max(min(fa_rate, 1 - epsilon), epsilon);
    dp = norminv(hit_rate) - norminv(fa_rate);
end