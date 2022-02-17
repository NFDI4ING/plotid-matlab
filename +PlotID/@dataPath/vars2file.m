function obj = vars2file(obj,isStruct)
%vars2file creates a temporary file for all variables in inputPaths
% the number of inputPaths is reduced by the number of variables

tmpEnv= getenv('TMP');
tmpDir = fullfile(tmpEnv,'PlotID');
if ~isfolder(tmpDir)
    mkdir(tmpDir);
end
obj.tmpPath = fullfile(tmpDir,[obj.ID,'_vars.mat']); 

% save only the first struct (intended) 
struct = obj.DataPaths{isStruct};
save(obj.tmpPath,'-struct','struct');

% remove variable from Datapath
obj.DataPaths(isStruct) = [];
% add tmppath as Datapath

obj.DataPaths{end+1} = obj.tmpPath;

end

