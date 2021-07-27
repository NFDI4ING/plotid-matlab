function [status] = fileCompare(filename1,filename2)
%fileCompare checks if file1 is (binary) identical to file 2
% the functions uses the windows system function fc or the unix function
% diff

[~,~,ext1] = fileparts(filename1); 
[~,~,ext2] = fileparts(filename2);

if ~isequal(ext1,ext2)
    %warning('File extension are not identical');
    status = false;
    return
end

if ispc
    [status,result] = system(['fc ' filename1 ' ' filename2]);

elseif isunix %untested!
    [status,result] = system(['diff ' filename1 ' ' filename2]);
else
    warning('Platform not supported')
end


end

