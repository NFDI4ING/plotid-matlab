function config = wizard(mode)
%wizard creates config files depending on the selected mode
% initilise ask only for the input that is neccessary to run plotID

config = struct();
switch mode
    case 'initilise'
        config.Author = inputRequired('your Name');
        config.ProjectID = inputRequired('your Project Number');

        msg = ['Do you want to add a remote path?' newline,...
            'Otherwise your files will be stored locally.' newline,...
            '>ou can add this later by rerunning the initilisation.'];
        disp(msg);                
        m = input('Do you want add a remothe path, Y/N [Y]:','s');

        if ismember(m,{'Y','y'})
           config.ServerPath = uigetdir();
        end
    otherwise
        error('wizard mode undefined in CLASS config');
end %switch

end

function usrTxt = inputRequired(msg)
%Input Dialog that repeats if left empty
inputRequired = true;
while inputRequired
    prompt = ['Please enter ', msg , ':'];
    inpt = input(prompt,'s');
    if isempty(inpt)
        disp('Input must not be empty!');
    else
        usrTxt = inpt;
        inputRequired = false;
    end
end
end 