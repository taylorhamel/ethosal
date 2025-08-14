function plotEthosDprime(dpMatrix, subjects, trialTypes, categoryName)
% plotEthosDprime - Plots d′ by subject and trial type for a given category
%
% INPUTS:
%   dpMatrix    - [subjects x trialTypes] d′ matrix
%   subjects    - cell array of subject IDs
%   trialTypes  - cell array of trial type strings ('HH','HL', etc.)
%   categoryName- string, name of the image category (optional)

if nargin < 4
    categoryName = '';
end

figure;
bar(dpMatrix, 'grouped');
xticks(1:length(subjects));
xticklabels(subjects);
legend(trialTypes, 'Location','bestoutside');
ylabel('d′');
xlabel('Subject');
if ~isempty(categoryName)
    title(['d′ by Image Category: ', categoryName]);
else
    title('d′ by Subject and Trial Type');
end
ylim([0 7]);
grid on;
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
 