function Publish(DataPaths, ID, figures, options)
%Publishes Saves Plot, Data and Measuring script 
%   Detailed explanation goes here
%   Location sets the storage location. local is in the current folder (an
%   export folder will be created), server is a remote Path
%   two Methods are implemented individual stores the data for each plot
%   while centralized uses a data folder and uses reference links to the
%   original data

arguments
   DataPaths
   ID (1,:) {mustBeNonzeroLengthText} % ID must be provided
   figures (1,:) {mustBeFigure} % Checks if Figures are figures
   options.Location {mustBeMember(options.Location ,['local','server','CI-Test'])} = 'local' % storage path
   options.Method {mustBeMember(options.Method ,['individual','centraliced'])} = 'individual'
   options.CopyUserFCN (1,1) {mustBeNumericOrLogical} = true 
end

switch options.Location 
    case 'local'
         storPath = fullfile(pwd,'export');
    case 'server'
        storPath = '\\FST-220\Jans-50GB-SMB\Lemmer';
    case 'CI-Test'
        storPath = fullfile(pwd,'CI_files','export');
end
folderName = char(ID);

%% Create Data-Directory
addpath(storPath);
if mkdir(fullfile(storPath,folderName))
else
    error('Directory could not be created - check remote path and permissions');
end

disp('Publishing started');

%% Create a Copy of the script and User functions(optional)
createFileCopy({[DataPaths.script,'.m']},folderName,storPath,ID, 'script');

if options.CopyUserFCN
   [fList,pList] = matlab.codetools.requiredFilesAndProducts(DataPaths.script);
   % plist contains the required MATLAB Toolboxes, maybe usefull in future
   fList = fList(~ismember(fList,[DataPaths.script,'.m'])); % rmv script from list
   fList = removePltIdFiles(fList); % Do not copy files that are part of plot ID
   if ~isempty(fList)
       createFileCopy(fList,folderName,storPath,ID,'userFcn');
   end
end

%% Research data handeling
switch options.Method
    case 'centraliced' % Work in progresss!!!
        %check if data folder exists
        if ~isfolder(fullfile(storPath,'data'))
            mkdir(fullfile(storPath,'data'));
        end
        %list all files
        fList = dir(fullfile(storPath,'data', '**\*.*'));  %get list of files and folders in any subfolder
        fList = fList(~[fList.isdir]);  %remove folders from list
        fList = struct2table(fList);
        
        % Check if the new plot is based on the original data-set    
            % copy the data(once)
        for i=1:numel(DataPaths.rdata)            
            % check if identical file exists (status = 1)
            [status, idx] = fileCompare(DataPaths.rdata{i},fList);
            if status
               sourcePath = fList.name{idx};
               createLinkedHDF5(sourcePath,storPath,ID);
            else % no identical file exists
               createFileCopy(DataPaths.rdata,'data',storPath,ID,'dataCentral');
            end
        end
    case 'individual'
        % Create a copy of the research data    
        createFileCopy(DataPaths.rdata,folderName,storPath,ID, 'data');
end
%% Export the Plots
%try 
   for i=1:numel(figures)
       fig = figures(i);
       PlotName = [ID,'_plot',num2str(i)]; % Der Plotnamen
       RemotePath = fullfile(storPath ,folderName, PlotName);
       % Matlab figure
       savefig(fig,RemotePath);
       exportgraphics(fig,[RemotePath,'.png'],'Resolution',300);
       disp([num2str(i),' of ',num2str(numel(figures)),' figures exported']);
   end
%catch 
    %warning('Plot export was not sucessful')
%end

disp(['publishing of ', ID , ' done']);

end %function

function [] = createFileCopy(filePaths,folderName,storPath,ID,type)
% Creates a copy of the files (can used for multiple paths in a cell array)
% folderName is the name of the exporting folder
    disp(['start to copy ', type]);  
            
%     try        
        for i = 1:numel(filePaths)
            FileNameAndLocation = filePaths{i};
            [~,name,ext] = fileparts(filePaths{i}); % get the extension
                          
            switch type
                case 'data'
                    sufix = '_data';
                    newfile = sprintf([ID, sufix, '_' , num2str(i) ,ext]);
                case 'dataCentral'
                    %keep original name
                    newfile = sprintf([name,ext]);
                case 'script'
                    sufix = '_script';
                    newfile = sprintf([ID, sufix ,ext]);
                case 'userFcn'
                    %keep original name
                    newfile = sprintf([name,ext]);
                otherwise 
                    error([type,' is not a valid type for createFileCopy'])
            end %switch 
            
            % Write the file
            RemotePath = fullfile(storPath,folderName, newfile);
            copyfile(FileNameAndLocation,RemotePath);
        end
        disp([type, ' sucessfully published']);
%     catch
%         warning([type,' export was not sucessful'])
%    end %try
end

function tf = mustBeFigure(h)
%checks if input is a figure object
  tf = strcmp(get(h, 'type'), 'figure') & isa(h, 'matlab.ui.Figure');
end
