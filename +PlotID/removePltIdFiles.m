function [fListClean] = removePltIdFiles(fList)
%removePltIdFiles removes functions that are part of PlotID out of flist
%   Detailed explanation goes here

[~,names,ext] = fileparts(fList);
names = strcat(names, ext); % add ext for comparison

% Get a list of all .m files that are part of Plot id
packageContent = what('PlotID');
% packageContent.classes has no extensions
PltID_flist = [packageContent.m; strcat(packageContent.classes,'.m')]; 

% Comparison and filter
fListClean = fList(~ismember(names,PltID_flist));
end

