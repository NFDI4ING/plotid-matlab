function [status] = createLinkedHDF5(SourceFile,TargetPath,ID)
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here

plist_id = 'H5P_DEFAULT';

% Work in Progress... Problem mit dem Pfad...

%try
    fid = H5F.create(fullfile(TargetPath,[ID,'_data.h5']));
    %create External Link to Sourcefile in the Group linkToExternal
    H5L.create_external(SourceFile,'/',fid, SourceFile ,plist_id,plist_id);
    H5F.close(fid);
    status = 1;
% catch
%     warning('No linked HDF file was created');
%     status = 0;
% end

end

