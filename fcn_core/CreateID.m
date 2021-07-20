function [ID] = CreateID(method)
%CreateID Creates an Identifier (char)
%   Creates an (sometimes unique) identifier based on the selected method
%   if no method is selected method 1 will be the default method
arguments
    method (1,1) {mustBeNumeric} = 1
end

switch method 
    case 1 % UNIX Time in seconds as HEX
        ID = posixtime(datetime('now')); %get current Unix time
        ID = dec2hex(int32(ID)); % get it as Hex
        pause(0.5); %Pausing for unique IDs
    otherwise
        error('The requested method is not defined yet');
end

end
