function [results, accMatrix, dpMatrix] = computeEthosByCategory(R)
% Compute accuracy and d′ per subject, trial type, and image category
%
% INPUT:
%   R - concatenated table of ethosal results (with columns SubjID, sciTrialType, tResp, tBon, Folder1Key, Folder2Key)
%
% OUTPUT:
%   results    - struct with fields for each subject, trial type, category
%   accMatrix  - accuracy matrix [subjects x trialTypes x categories]
%   dpMatrix   - d′ matrix [subjects x trialTypes x categories]

% Define trial types and categories
trialTypes = {'HH','HL','LH','LL'};
categories = {'baby','plant','food'};
subjects = unique(R.SubjID);

% Initialize matrices
accMatrix = nan(length(subjects), length(trialTypes), length(categories));
dpMatrix  = nan(length(subjects), length(trialTypes), length(categories));
results.subjects = subjects;
results.trialTypes = trialTypes;
results.categories = categories;

% Assign image categories based on Folder keys
R.StimCategory = repmat("unknown", height(R), 1);
isBaby  = ismember(R.Folder1Key, {'H','L'}) & ismember(R.Folder2Key, {'H','L'});
isFood  = ismember(R.Folder1Key, {'F','f'}) & ismember(R.Folder2Key, {'F','f'});
isPlant = ismember(R.Folder1Key, {'N','n'}) & ismember(R.Folder2Key, {'N','n'});
R.StimCategory(isBaby) = "baby";
R.StimCategory(isFood) = "food";
R.StimCategory(isPlant)= "plant";

% Loop through categories
for c = 1:length(categories)
    catName = categories{c};
    cat_data = R(strcmp(R.StimCategory, catName), :);

    for s = 1:length(subjects)
        subj = subjects{s};
        subj_data = cat_data(strcmp(cat_data.SubjID, subj), :);

        for t = 1:length(trialTypes)
            type_data = subj_data(strcmp(subj_data.sciTrialType, trialTypes{t}), :);

            % Only completed trials
            lComp = LEth.completed(type_data);
            type_data = type_data(lComp, :);

            isChange = type_data.StimChangeTF == 1;
            saidChange = type_data.iResp == 1;
            [hit, miss, cr, fa] = classifyOutcomes(isChange, saidChange);

            total = sum(hit) + sum(miss) + sum(cr) + sum(fa);
            if total > 0
                accMatrix(s,t,c) = (sum(hit)+sum(cr))/total*100;
            end
            if sum(hit)+sum(miss)>0 && sum(fa)+sum(cr)>0
                dpMatrix(s,t,c) = bounded_dprime(sum(hit)/(sum(hit)+sum(miss)), sum(fa)/(sum(fa)+sum(cr)));
            end

            % Store in results struct
            results.(subj).(catName).(trialTypes{t}).Hits   = sum(hit);
            results.(subj).(catName).(trialTypes{t}).Misses = sum(miss);
            results.(subj).(catName).(trialTypes{t}).CR     = sum(cr);
            results.(subj).(catName).(trialTypes{t}).FA     = sum(fa);
            results.(subj).(catName).(trialTypes{t}).Accuracy = accMatrix(s,t,c);
            results.(subj).(catName).(trialTypes{t}).dprime   = dpMatrix(s,t,c);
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