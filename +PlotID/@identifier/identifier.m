classdef identifier
    %IDENTIFIER Summary of this class goes here
    %   Detailed explanation goes here
    
    properties (SetAccess = protected)   
        ID
        projectID
        figure
        %IDf
    end
    
    methods
        function obj = identifier(figure, TagPlotOptions)
            %IDENTIFIER Construct an instance of this class
            %   Detailed explanation goes here
            obj.ID = figure.Tag;
            obj.figure = figure;
            obj.projectID = TagPlotOptions.ProjectID;
        end
        
        function disp(obj)
            % displays the PlotID when object is called 
            fprintf([obj.ID, newline]);
        end
        
%         function output = get.IDf(obj)
%            [obj.IDf ,~, ~] = obj.friendlyID(obj.ID);
%            output = obj.IDf;
%         end

        
    end
    
    methods (Static)
        ID = CreateID(method)
        [IDf, PrjID, Str] = friendlyID(ID)
    end
end

