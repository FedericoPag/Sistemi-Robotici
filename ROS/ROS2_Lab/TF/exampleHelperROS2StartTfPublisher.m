%exampleHelperROS2StartTfPublisher Launch background publisher of Tf data
%   See also exampleHelperROS2StopTfPublisher.

%   Copyright 2022 The MathWorks, Inc.

% Create tf topic for publishing transformations
tfpub = ros2publisher(node, '/tf', 'tf2_msgs/TFMessage');

% Create a timer for publishing tf messages
tfpubtimer = ExampleHelperROS2Timer(0.1, {@exampleHelperROS2TfPubTimer, node, tfpub});
