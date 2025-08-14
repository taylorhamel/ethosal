%% Ethological Salience Behavioral Analysis - Neutral Data



%% ---- Raw Data Location ---- 
%% =================THIS IS WHERE YOU WILL CHANGE THINGS=================
% % Copy and paste the file folder/path to where the RAW data files are
% % stored on your machine.

folder = '/Users/taylor/Psychophysics/etholsaloutput/neutral/all'

%% ---- Concatenate Data ----
output = concatEthosFiles(folder);

%% ---- Load Data ----
% Pops up a file selection dialog for the file you just saved
[file, path] = uigetfile('*.mat', 'Select the concatenated data file');
if isequal(file,0) || isequal(path,0)
    error('No file selected.');
end
Y = load(fullfile(path, file));
R = Y.output;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% ANALYSIS


%% ---- Compute Overall Metrics ----
[results, accMatrix, dpMatrix] = computeEthosMetrics(R);

%% ---- Plot ----
% Accuracy by subject & trial type
plotAccuracyBar(accMatrix, results.subjects, results.trialTypes);
plotDPrimeBar(dpMatrix, results.subjects, results.trialTypes);


%% ---- Parse Results by Image Category (Baby, Burger, Bush) ----

[results, accMatrix, dpMatrix] = computeEthosByCategory(R);

%% ---- Plot ----
categories = {'baby','plant','food'};
subjects = unique(R.SubjID);
trialTypes = {'HH','HL','LH','LL'};

for c = 1:length(categories)
    catName = categories{c};
    plotAccuracyCat(accMatrix(:,:,c), subjects, trialTypes, catName);
    plotDPrimeCat(dpMatrix(:,:,c), subjects, trialTypes, catName);
end

 

