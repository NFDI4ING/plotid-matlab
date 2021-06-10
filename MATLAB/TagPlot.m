function [outputArg1,outputArg2] = TagPlot(figs)
%TagPlot adds IDs to figures
%   TagPlot can Tag multiple figures at once
arguments
    figs (1,:) {mustBeFigure}
end

for n = 1:numel(figs)
    ID = CreateID;
end


function tf = mustBeFigure(h) %check if input is a figure object
  tf = strcmp(get(h, 'type'), 'figure') & isa(h, 'matlab.ui.Figure');
end

end