% test skript
clear; clc; close all;
addpath('fcn_core','fcn_help');
addpath('CI_files'); % Test scripts

try
    delete testdata_2.h5;
end

ProjectID = 'JL01';
%% Data
% some random data

x = linspace(0,7);
y = rand(1,100)+2;
dataset1 = 'test_data.mat';
save('test_data.mat','x','y');


% some data as .h5
x1 = linspace(0,2*pi);
y1 = sin(x1)+2;

% define file path & name
fpath = "./testdata_2.h5";
dataset2 = 'testdata_2.h5';

% create hdf5 file and dataset > write data to hdf5 file / dataset
h5create(fpath, "/x1", size(x1), "Datatype", class(x1))
h5create(fpath, "/y1", size(y1), "Datatype", class(y1))
h5write(fpath, "/x1", x1)
h5write(fpath, "/y1", y1)

%% Plotting

fig(1) =figure;
plot(x,y,'-k');
box off
set(gca, 'TickDir', 'out', 'YLim', [0,4]);

hold on
%fig(2) =figure;
plot(x1,y1,'-r');
set(gca, 'TickDir', 'out', 'YLim', [0,4]);
%% Tag the plot
[figs, ID] = TagPlot(fig, ProjectID);

%% call a dummy function
a=1;
a = example_fcn(a);

%% publishing

% The functions needs the file location, the location of the data and the
% figure
path.script = mfilename('fullpath'); % filename of the m.script

% file name of the data
path.rdata =  {dataset1,dataset2} ; % don't forget the extension

Publish(path, ID, figs, 'Location', 'local','Method','centraliced')

%% Second Plot with identical data to test centralized method
% 
% fig2 =figure;
% plot(x,y,'-k');
% hold on
% plot(x1,y1,'-r');
% 
% [fig2, ID] = TagPlot(fig2, ProjectID);
% 
% Publish(path, ID, fig2, 'Location', 'local','Method','centraliced')