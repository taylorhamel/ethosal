clear
%% Ethological Salience Behavioral Analysis - Goal Directed Data



%% ---- Raw Data Location ---- 
%% =================THIS IS WHERE YOU WILL CHANGE THINGS=================
% % Copy and paste the file folder/path to where the RAW data files are
% % stored on your machine.

folder = '/Users/taylor/Psychophysics/etholsaloutput/goaldirectedface/all';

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
[results, acc_matrix, dp_matrix] = computeGDMetrics(R);

subjects = unique(R.SubjID);
types = {'HH','HL','LH','LL'};
%% ---- Plot ----
plotGDAccuracy(acc_matrix, subjects, types);
plotGDDPrime(dp_matrix, subjects, types);

types = {'HH','HL','LH','LL'};
attendLabels = {'AttendIn','AttendOut'};

plotSalienceByDPrimeGD(dp_matrix, types, attendLabels);


