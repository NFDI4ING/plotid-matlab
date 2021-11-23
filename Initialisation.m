%% This is the PlotID Initialisation file
% Please run this script before using PlotID

%% Step 1: Add plotID location to you MATLAB path via startup.m
% Change the current folder to the folder of this m-file.
%% ToDO: Delete and add to readme 
% plotIDpath = fileparts(which(mfilename));
% % Add PlotID path to your startup.m file
% fid = fopen(fullfile(userpath,'startup.m'),'a+');
% cmdStr = ['addpath(''', plotIDpath,''');'];
% fprintf(fid,'%s\n', cmdStr);
% fclose(fid);

%% Section 2 Config File
% To make things easy, you should use the config file. The following wizard
% will help you create one:
writeConfig = true;

% Ask User if current config should be overwritten
if isfile('config.json')
    m = input('Do you want to overwrite the current config file, Y/N [Y]:','s');
    writeConfig = ismember(m,{'Y','y'});
end    

if writeConfig
   config = PlotID.config.wizard('initialise');
   fid = fopen('config.json','w');
   txt = jsonencode(config,'PrettyPrint',true);
   fwrite(fid,txt);
   fclose(fid);
end

%%
clc
disp('Initialisition done.')
