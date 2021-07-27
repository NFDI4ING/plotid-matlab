function [status, id] = fileCompare(filename,fileList)
%fileCompare checks if file1 is (binary) identical to a file in filelist
% it returns a sttus and the id of the identical file
% the functions uses the windows system function fc or the unix function
% diff

%% Not working!!!

[~,~,ext1] = fileparts(filename); 
id = zeros(numel(fileList),1);

for i=1:numel(fileList)
    [~,~,ext2] = fileparts(fileList{i});

    if ~isequal(ext1,ext2)
        %warning('File extension are not identical');
        status = false;
        return
    end

    if ispc
        [status,~] = system(['fc ' filename ' ' fileList{i}]);
        % 0 -> identical, 1 -> not identical
         id(i) = ~status; % false (not identical), true(identical)
          
    elseif isunix %untested!
        [status,~] = system(['diff ' filename ' ' fileList{i}]);
        id(i) = ~status; % ???
    else
        warning('Platform not supported')
    end

end

end

