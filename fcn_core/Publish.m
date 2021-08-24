function Publish(DataPaths, ID, figures, options)
%Publishes saves plot, data and measuring script 
%   Location sets the storage location. 'local' sets the storage location
%   to the current folder (an export folder will be created), 'server' is a
%   remote path.
%   Two Methods are implemented 'individual' stores the data for
%   each plot while 'centralized' uses a data folder and uses reference links
%   to the original data (hdf5 only).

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
        % check if data folder exists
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
            [~, idx] = fileCompare(DataPaths.rdata{i},fList);
            % create Linked HDF5 files for identical files
            if any(idx)
            sourcePath = fList.name{idx}; % If there are multiple copies already, this only picks the last entry
            if contains(sourcePath,{'.h5','.hdf5'}) % Linking only for HDF5
                createLinkedHDF5(sourcePath,storPath,ID);
            end
            else % no identical file exists
               createFileCopy(DataPaths.rdata{i},'data',storPath,ID,'dataCentral');
            end
        end
    case 'individual'
        % Create a copy of the research data    
        createFileCopy(DataPaths.rdata,folderName,storPath,ID, 'data');
end
%% Export the Plots
try 
   for i=1:numel(figures)
       fig = figures(i);
       PlotName = [ID,'_plot',num2str(i)]; % Der Plotnamen
       RemotePath = fullfile(storPath ,folderName, PlotName);
       % Matlab figure
       savefig(fig,RemotePath);
       exportgraphics(fig,[RemotePath,'.png'],'Resolution',300);
       disp([num2str(i),' of ',num2str(numel(figures)),' figures exported']);
   end
catch 
    warning('Plot export was not successful')
end

disp(['publishing of ', ID , ' done']);

end %function

function tf = mustBeFigure(h)
%checks if input is a figure object
  tf = strcmp(get(h, 'type'), 'figure') & isa(h, 'matlab.ui.Figure');
end
