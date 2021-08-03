function [status, id] = fileCompare(filename,fileList)
%fileCompare checks if file1 is (binary) identical to a file in filelist
% it returns a sttus and the id of the identical file
% the functions uses the windows system function fc or the unix function
% diff

if isempty(fileList)
   % no comparison necessary
    status =false;
    return
end

[~,~,ext1] = fileparts(filename); 
id = zeros(numel(fileList),1);

for i=1:numel(fileList)
    [~,~,ext2] = fileparts(fileList(i).name);

    if ~isequal(ext1,ext2)
        %warning('File extension are not identical');
        status = false;
        continue
    end

    filepath = fullfile(fileList(i).folder,fileList(i).name);
    if ispc
        [status,~] = system(['fc ' filename ' ' filepath]);
        % 0 -> identical, 1 -> not identical
         status = ~status; % false (not identical), true(identical)
         id(i) = status;
          
    elseif isunix %untested!
        [status,~] = system(['diff ' filename ' ' filepath]);
        id(i) = ~status; % ???
    else
        warning('Platform not supported')
    end

end

end

