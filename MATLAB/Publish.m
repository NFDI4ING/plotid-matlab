function Publish(DataPaths, ID, figures, options)
%Publishes Saves Plot, Data and Measuring script 
%   Detailed explanation goes here
arguments
   DataPaths
   ID (1,:) {mustBeNonzeroLengthText} % ID must be provided
   figures (1,:) {mustBeFigure} % Checks if Figures are figures
   options.Location {mustBeMember(options.Location ,['local','server'])} = 'local' % storage path
end

switch options.Location 
    case 'local'
        StorPath = fullfile(pwd,'export');
    case 'server'
        StorPath = '\\FST-220\Jans-50GB-SMB\Lemmer'; 
end
FolderName = char(ID);

%% Create Data-Directory
addpath(StorPath);
if mkdir(fullfile(StorPath,FolderName))
else
    error('Directory could not be created - check remote path and permissions');
end

disp('Publishing started');

%% Create a Copy of the script

try
    %FileNameAndLocation=['C:\Users\Lemmer\Documents\GitLab\plot_identifier\MATLAB\test'];
    FileNameAndLocation= DataPaths.script;
    newbackup=sprintf([ID,'_script.m']);
    currentfile=strcat(FileNameAndLocation, '.m');
    % Write a Copy of the Plotting Script 
    RemotePath = fullfile(StorPath,FolderName, newbackup);
    copyfile(currentfile,RemotePath);
    disp('Script sucessfully published');
catch
   warning('Script export was not sucessful')
end
%% Create a copy of the research data    
disp('Start to copy research data ...');
try 
    for i = 1:numel(DataPaths.rdata)
        FileNameAndLocation = DataPaths.rdata{i};
        [~,~,ext] = fileparts(DataPaths.rdata{i}); % get the extension
        newbackup=sprintf([ID,'_data',ext]);

        % Write a Copy of the Plotting Script 
        RemotePath = fullfile(StorPath,FolderName, newbackup);
        copyfile(FileNameAndLocation,RemotePath);
    end
    disp('Research data sucessfully published'); 
catch
 warning('Research data export was not sucessful')
end

%% Export the Plots
%try 
   for i=1:numel(figures)
       fig = figures(i);
       PlotName = [ID,'_plot',num2str(i)]; % Der Plotnamen
       RemotePath = fullfile(StorPath ,FolderName, PlotName);
       % Matlab figure
       savefig(fig,RemotePath);
       exportgraphics(fig,[RemotePath,'.png'],'Resolution',300);
       disp([num2str(i),' of ',num2str(numel(figures)),' figures exported']);
   end
%catch 
    %warning('Plot export was not sucessful')
%end

disp(['Publishing of ', ID , ' done']);

end %function

function tf = mustBeFigure(h) %checks if input is a figure object
  tf = strcmp(get(h, 'type'), 'figure') & isa(h, 'matlab.ui.Figure');
end
