function [status] = fileCompare(filename1,filename2)
%UNTITLED2 Summary of this function goes here
%   Detailed explanation goes here

[~,~,ext1] = fileparts(filename1); 
[~,~,ext2] = fileparts(filename2);

if ~isequal(ext1,ext2)
    warning('File extension are not identical');
    status = false;
    return
end

if ispc
    filename2 = 'export\JL01-60DB3572\JL01-60DB3572_data.h5';
    filename1 = 'export\JL01-60DB3576\JL01-60DB3576_data.h5';
    [status,result] = system(['fc ' filename1 ' ' filename2]);

elseif isunix %untested!
    filename2 = 'export/JL01-60DB3572/JL01-60DB3572_data.h5';
    filename1 = 'export/JL01-60DB3576/JL01-60DB3576_data.h5';
    [status,result] = system(['diff ' filename1 ' ' filename2]);
else
    warning('Platform not supported')
end


end

