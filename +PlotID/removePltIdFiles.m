function [fListClean] = removePltIdFiles(fList)
%removePltIdFiles removes functions that are part of PlotID out of flist
%   Detailed explanation goes here

[~,names,ext] = fileparts(fList);
names = strcat(names, ext); % add ext for comparison

% Get a list of all .m files that are part of Plot id
packageContent = what('PlotID');
PltID_flist = packageContent.m; %get list of files 

% Comparison and filter
fListClean = fList(~ismember(names,PltID_flist));
end

