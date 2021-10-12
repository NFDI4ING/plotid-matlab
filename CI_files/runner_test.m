%Test 1
try
    resultt = runner_testing
catch
    warning("Error in Test1");
end
exit(resultt)

function [result] = runner_testing()
%RUNNER_TESTING testing function to test, if the runner is set up properly
    result = true;
    disp(pwd);
    result = version; disp(result); result = isempty(result); disp(result); result = int8(result); disp(result); pause(5);
end
