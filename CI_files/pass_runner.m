function [retVal] = pass_runner()
%pass_runner testing function to test, if the runner is set up properly
    retVal = 0; % test should succeed !
    fid = fopen(fullfile('log.txt'),'w');
	txt = ['This is a test, Errorstate: ', num2str(retVal)];
    fprintf(fid,txt); 
    fclose(fid);
end
