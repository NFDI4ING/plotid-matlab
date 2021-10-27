function [result] = default_test()
%default_test() This is a simple test if Plot ID works for the default settings
%   Detailed explanation goes here

clear; clc; close all;

% clean up, if previous run failed
try
    delete CI_files/export/* CI_files/*.mat CI_files/*.h5
    rmdir('CI_files/export','s');
end

try
    ProjectID = 'Test01';
    %% Data
    % some random data
    x = linspace(0,7);
    y = rand(1,100)+2;
    dataset1 = 'test_data.mat';
    pwd
    save('CI_files/test_data.mat','x','y');
    % some data as .h5
    x1 = linspace(0,2*pi);
    y1 = sin(x1)+2;

    % define file path & name
    fpath = "CI_files/testdata2.h5";
    dataset2 = 'CI_files/testdata2.h5';

    % create hdf5 file and dataset > write data to hdf5 file / dataset
    h5create(fpath, "/x1", size(x1), "Datatype", class(x1))
    h5create(fpath, "/y1", size(y1), "Datatype", class(y1))
    h5write(fpath, "/x1", x1)
    h5write(fpath, "/y1", y1)

    %% Plotting

    fig(1) =figure('visible','off');
    plot(x,y,'-k');
    hold on
    plot(x1,y1,'-r');

    %% Tag the plot
    try
        [figs, ID] = PlotID.TagPlot(fig,'ProjectID', ProjectID);

        %% call a dummy function
        a=1;
        a = example_fcn(a);

        %% publishing

        % The functions needs the file location, the location of the data and the
        % figure
        script = [mfilename('fullpath'),'.m']; % filename of the m.script

        % file name of the data
        rdata =  {dataset1,dataset2} ; % don't forget the extension

        PlotID.Publish(rdata,script, figs, 'Location', 'CI-Test')
        result = true;

        % clean up 
        delete CI_files/export/* CI_files/*.mat CI_files/*.h5 
        rmdir('CI_files/export','s'); 

        clc;

    catch
        result = false;
        warning('simple_test failed in Stage 2');
    end
catch    
     result = false;
     warning('simple_test failed in Stage 1'); 
end

end

