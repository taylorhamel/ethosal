function [results, accMatrix, dpMatrix] = computeEthosMetrics(R)
% Compute accuracy and d′ per subject, trial type, and category

subjects = unique(R.SubjID);
trialTypes = {'HH','HL','LH','LL'};
categories = {'baby','plant','food'};

% Initialize
results.subjects = subjects;
results.trialTypes = trialTypes;
results.categories = categories;

accMatrix = nan(length(subjects), length(trialTypes));
dpMatrix = nan(length(subjects), length(trialTypes));

for s = 1:length(subjects)
    subj = subjects{s};
    subj_data = R(strcmp(R.SubjID, subj), :);

    for t = 1:length(trialTypes)
        type_data = subj_data(strcmp(subj_data.sciTrialType, trialTypes{t}), :);
        lComp = LEth.completed(type_data); % completed trials
        type_data = type_data(lComp, :);

        isChange = type_data.StimChangeTF == 1;
        saidChange = type_data.iResp == 1;
        [hit, miss, cr, fa] = classifyOutcomes(isChange, saidChange);

        % Accuracy
        total = sum(hit) + sum(miss) + sum(cr) + sum(fa);
        if total > 0
            acc = (sum(hit) + sum(cr))/total;
            accMatrix(s,t) = acc*100;
        end

        % d′
        if sum(hit)+sum(miss)>0 && sum(fa)+sum(cr)>0
            dpMatrix(s,t) = bounded_dprime(sum(hit)/(sum(hit)+sum(miss)), sum(fa)/(sum(fa)+sum(cr)));
        end
    end
end
end

%% Subfunctions

% Calculating H,M,FA,CR
function [hit, miss, cr, fa] = classifyOutcomes(isChange, saidChange)
    hit  = isChange & saidChange;
    miss = isChange & ~saidChange;
    cr   = ~isChange & ~saidChange;
    fa   = ~isChange & saidChange;
end

% Replicating Jun's bounded d-prime
function dp = bounded_dprime(hit_rate, fa_rate)
    epsilon = 1e-5;
    hit_rate = max(min(hit_rate, 1 - epsilon), epsilon);
    fa_rate = max(min(fa_rate, 1 - epsilon), epsilon);
    dp = norminv(hit_rate) - norminv(fa_rate);
end