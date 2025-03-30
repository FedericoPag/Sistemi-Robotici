%% ROS advanced Topics
clear
close all
clc

%% TF
node = ros2node("my_node",25);
exampleHelperROS2StartTfPublisher

tftree = ros2tf(node);
tftree.AvailableFrames      % shows current tf

mountToCamera = getTransform(tftree,"mounting_point","camera_center");
mountToCameraTransl = mountToCamera.transform.translation;
mountToCameraRot = mountToCamera.transform.rotation;

mountToCamreraRot_deg = rad2deg(quat2eul([mountToCameraRot.w mountToCameraRot.x mountToCameraRot.y mountToCameraRot.z]));

%% 
wheelMsg = ros2message("geometry_msgs/TransformStamped");
wheelMsg.child_frame_id = 'wheel';
wheelMsg.header_frame_id = 'robot_base';

% [0 -0.2 -0.3] wrt y-axis
wheelMsg.transform.translation.x = 0;
wheelMsg.transform.translation.y = -0.2;
wheelMsg.transform.translation.z = -0.3;

quatrot = axang2quat([0 1 0 deg2rad(30)]);
wheelMsg.transform.rotation.w = quatrot(1);
wheelMsg.transform.rotation.x = quatrot(2);
wheelMsg.transform.rotation.y = quatrot(3);
wheelMsg.transform.rotation.z = quatrot(4);

sendTransform(tftree,wheelMsg);

%% URDF
smimport("DoublePendulum.urdf");

%% ROS bag
bag = rosbag("ros_turtlesim.bag");
selPose = select(bag, "Topic", "/turtle1/pose");
poseMsg = readMessages(selPose,"DataFormat","struct");

xPos = cellfun(@(m) double(m.X),poseMsg);
yPos = cellfun(@(m) double(m.Y),poseMsg);

figure(1)
plot(xPos,yPos);
