%% This is the PlotID Initialisation file
% Please run this script before using PlotID

%% Step 1: Add plotID location to you MATLAB path
% This is necessary to use PlotID in your personal MATLAB Scripts
addpath(pwd);
savepath;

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
   config = PlotID.config.wizard('initilise');
   fid = fopen('config.json','w');
   txt = jsonencode(config,'PrettyPrint',true);
   fwrite(fid,txt);
   fclose(fid);
end

%%
disp('Initialisition done.')
