function [results, acc_matrix, dp_matrix] = computeGDmetrics(R)
% computeGDmetrics Analyze goal-directed ethosal trials
% R: table of trial data with SubjID, sciTrialType, iResp, StimChangeTF
% Returns:
%   results: struct with hits/misses/CR/FA/Accuracy/d' per subject, trial type, attention
%   acc_matrix: subjects x trial types (accuracy)
%   dp_matrix: subjects x trial types (d')

subjects = unique(R.SubjID);
types = {'HH', 'HL', 'LH', 'LL'};
attend_labels = {'AttendIn', 'AttendOut'};

results = struct();
acc_matrix = nan(length(subjects), length(types), length(attend_labels));
dp_matrix = nan(length(subjects), length(types), length(attend_labels));

for s = 1:length(subjects)
    subj = subjects{s};
    subj_data = R(strcmp(R.SubjID, subj), :);

    % logicals for Attend In / Out
    lAttendIn  = LEth.attendIn(subj_data);
    lAttendOut = LEth.attendOut(subj_data);
    attend_data = {subj_data(lAttendIn, :), subj_data(lAttendOut, :)};

    for a = 1:2
        this_attend_label = attend_labels{a};
        this_data = attend_data{a};

        for t = 1:length(types)
            trial_type = types{t};
            type_data = this_data(strcmp(this_data.sciTrialType, trial_type), :);

            % Only completed trials
            lComp = LEth.completed(type_data);
            valid_trials = type_data(lComp, :);

            % Classify outcomes
            if ~isempty(valid_trials)
                isChange = valid_trials.StimChangeTF == 1;
                saidChange = valid_trials.iResp == 1;
                [hit, miss, cr, fa] = classifyOutcomes(isChange, saidChange);

                nHit = sum(hit);
                nMiss = sum(miss);
                nCR = sum(cr);
                nFA = sum(fa);
                total = nHit + nMiss + nCR + nFA;
                acc = (nHit + nCR) / total;

                if (nHit + nMiss > 0) && (nFA + nCR > 0)
                    hit_rate = nHit / (nHit + nMiss);
                    fa_rate = nFA / (nFA + nCR);
                    dp = bounded_dprime(hit_rate, fa_rate);
                else
                    dp = NaN;
                end

                % Store
                results.(subj).(this_attend_label).(trial_type).Hits = nHit;
                results.(subj).(this_attend_label).(trial_type).Misses = nMiss;
                results.(subj).(this_attend_label).(trial_type).CR = nCR;
                results.(subj).(this_attend_label).(trial_type).FA = nFA;
                results.(subj).(this_attend_label).(trial_type).Accuracy = acc;
                results.(subj).(this_attend_label).(trial_type).dprime = dp;

                % Fill matrices for plotting
                acc_matrix(s,t,a) = acc*100;
                dp_matrix(s,t,a) = dp;
            end
        end
    end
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