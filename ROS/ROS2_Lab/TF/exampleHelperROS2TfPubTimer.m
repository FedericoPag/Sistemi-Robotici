function exampleHelperROS2TfPubTimer(~, ~, node, tfpub)
%exampleHelperROS2TfPubTimer - Timer update function called by tf example
%
%   See also exampleHelperROS2StartTfPublisher.

%   Copyright 2022 The MathWorks, Inc.

persistent tfmsg1 tfmsg2

if isempty(tfmsg1)
    tfmsg1 = newTF2Message(node, 'robot_base', 'mounting_point', [1.0 0 0], [1 0 0 0]);
    tfmsg2 = newTF2Message(node, 'mounting_point', 'camera_center', [0 0 0.5], [sqrt(2)/2 0 sqrt(2)/2 0]);
end

% Set current time stamp
currentTime = ros2time(node, 'now');
tfmsg1.transforms(1).header.stamp = currentTime;
tfmsg2.transforms(1).header.stamp = currentTime;

% Publish the transformations to /tf
if isvalid(tfpub)
    send(tfpub, tfmsg1);
    send(tfpub, tfmsg2);
end

end

function tf2Msg = newTF2Message(node, targetFrame, sourceFrame, translation, rotation)
%newTF2Message Create a new tf2_msgs/TFMessage with one transform

tfStampedMsg = newTransformStamped(...
        node, targetFrame, sourceFrame, translation, rotation);

tf2Msg = ros2message('tf2_msgs/TFMessage');
tf2Msg.transforms = tfStampedMsg;
end

function tfStampedMsg = newTransformStamped(node, targetFrame, sourceFrame, translation, rotation)
%newTransformStamped Create a new geometry_msgs/TransformStamped message

tfStampedMsg = ros2message('geometry_msgs/TransformStamped');
tfStampedMsg.child_frame_id = sourceFrame;
tfStampedMsg.header.frame_id = targetFrame;
tfStampedMsg.header.stamp = ros2time(node, 'now');

tfStampedMsg.transform.translation.x = translation(1);
tfStampedMsg.transform.translation.y = translation(2);
tfStampedMsg.transform.translation.z = translation(3);

tfStampedMsg.transform.rotation.w = rotation(1);
tfStampedMsg.transform.rotation.x = rotation(2);
tfStampedMsg.transform.rotation.y = rotation(3);
tfStampedMsg.transform.rotation.z = rotation(4);
end