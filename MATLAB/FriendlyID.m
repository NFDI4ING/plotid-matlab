function [IDf, Str] = FriendlyID(ID)
%FriendlyID Changes the Hex Number to a human friendly datetime and dateStr

%Remove Prefix
if contains(ID,'-')
   IDarray = split(ID, '-');
   ID = IDarray(2); %keep only the second part
end

ID = hex2dec(ID); % get it back as dec
IDf = datetime(ID,'ConvertFrom','posixtime');
Str = datestr(IDf);

end

