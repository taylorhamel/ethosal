function plotAccuracyCat(accMatrix, subjects, trialTypes, categoryName)
%Plots accuracy by subject and trial type for a given category
%
% INPUTS:
%   accMatrix   - [subjects x trialTypes] accuracy matrix (%)
%   subjects    - cell array of subject IDs
%   trialTypes  - cell array of trial type strings ('HH','HL', etc.)
%   categoryName- string, name of the image category (optional)

if nargin < 4
    categoryName = '';
end

figure;
bar(accMatrix, 'grouped');
xticks(1:length(subjects));
xticklabels(subjects);
legend(trialTypes, 'Location','bestoutside');
ylabel('Accuracy (%)');
xlabel('Subject');
if ~isempty(categoryName)
    title(['Accuracy by Image Category: ', categoryName]);
else
    title('Accuracy by Subject and Trial Type');
end
ylim([0 100]);
grid on;
end