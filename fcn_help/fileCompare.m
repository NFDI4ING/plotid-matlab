function [status, id] = fileCompare(filename,fileList)
%fileCompare checks if file1 is (binary) identical to a file in filelist
% it returns a sttus and the id of the identical file
% the functions uses the windows system function fc or the unix function
% diff

if isempty(fileList)
   % no comparison necessary
    status =false;
    id = 0;
    return
end

[~,~,ext1] = fileparts(filename); 
id = zeros(height(fileList),1);

for i=1:height(fileList)
    [~,~,ext2] = fileparts(fileList.name(i));

    if ~isequal(ext1,ext2)
        %warning('File extension are not identical');
        status = false;
        continue
    end

    filepath = fullfile(fileList.folder{i},fileList.name{i});
    if ispc
        [status,~] = system(['fc ' filename ' ' filepath]);
        % 0 -> identical, 1 -> not identical
         status = ~status; % false (not identical), true(identical)
                   
    elseif isunix %untested!
        [status,~] = system(['diff ' filename ' ' filepath]);
    else
        warning('Platform not supported')
    end
    
    if status == 1        
        id(i) = 1;
    else 
        % Status can also be any other number e.g. 2 
        id(i) = 0;
    end
    
    id =logical(id); %bugfix
end

end

