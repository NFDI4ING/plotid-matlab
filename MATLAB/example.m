% test skript
clear; clc; close all;

ProjectID = 'JL01';
%% Data
% some random data

x = linspace(1,100);
y = rand(1,100)+2;

save('test_data.mat','x','y');
%% Plotting

fig1 =figure;
plot(x,y,'-k');
box off
set(gca, 'TickDir', 'out', 'YLim', [0,4]);

% Tag the plot
[figs, ID] = TagPlot(fig1, ProjectID);

%% publishing

% The functions needs the file location, the location of the data and the
% figure
path.script = mfilename('fullpath'); % filename of the m.script

% file name of the data (should be extended to handle arrays)
path.rdata =  'data_test.mat'; % don't forget the extension

% no options defined yet
options = '';

Publish(path, ID, figs, options)

