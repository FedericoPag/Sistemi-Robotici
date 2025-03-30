function exampleHelperROSValetCloseFigures
% exampleHelperROSValetCloseFigures Close all the figures except the simulator visualization

% Copyright 2019 The MathWorks, Inc.

% Find all the figure objects
figHandles = findobj('Type', 'figure');
for i = 1: length(figHandles)
    if ~strcmp(figHandles(i).Name, 'Automated Valet Parking')
        close(figHandles(i));
    end
end
end