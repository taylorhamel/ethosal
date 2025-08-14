function plotSalienceByDPrimeGD(dpMatrix, types, attendLabels)
% Plot grouped d′ vs salience for goal-directed trials (baby faces)
% Mean ± SEM for AttendIn and AttendOut
%
% INPUTS:
%   dpMatrix     - [subjects x trialTypes x attendConditions] d′ matrix
%   types        - {'HH','HL','LH','LL'}
%   attendLabels - {'AttendIn','AttendOut'}
%
% X-axis order: LH, LL, HH, HL

xOrder = [3,4,1,2];  % LH, LL, HH, HL
xLabels = types(xOrder);

figure; hold on;
colors = lines(length(attendLabels));

for a = 1:length(attendLabels)
    yMean = mean(dpMatrix(:, xOrder, a), 1, 'omitnan');
    ySEM  = std(dpMatrix(:, xOrder, a), 0, 1, 'omitnan') / sqrt(size(dpMatrix,1));
    errorbar(1:length(xLabels), yMean, ySEM, '-o', 'LineWidth', 2, 'Color', colors(a,:));
end

xticks(1:length(xLabels));
xticklabels(xLabels);
xlabel('Trial Type / Salience');
ylabel('d′');
title('Goal-Directed Trials (Baby Faces)');
legend(attendLabels, 'Location','best');
grid on; box on;
hold off;
end


