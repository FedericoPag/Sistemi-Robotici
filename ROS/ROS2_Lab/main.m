%% ROS 2 MATLAB
clear
close all
clc

myRobot = mlrosbot;
myRobot.connect;

% ros2 node list
ros2 topic list
% ros2 topic list -t

my_node = ros2node("/my_node");

%% Subscribers
frontRangeSub = ros2subscriber(my_node,"/RP_frontRange");
% frontRangeMsg = receive(frontRangeSub);  % Distanza di 0.73 del robot dall'ostacolo

leftRangeSub = ros2subscriber(my_node,"/RP_leftRange");
% leftRangeMsg = receive(leftRangeSub);

rightRangeSub = ros2subscriber(my_node,"/RP_rightRange");
% rightRangeMsg = receive(rightRangeSub);

%% Publishers
lMotorPub = ros2publisher(my_node,"/RP_leftMotor","std_msgs/Float64");
lMotorMsg = ros2message(lMotorPub);

rMotorPub = ros2publisher(my_node,"/RP_rightMotor","std_msgs/Float64");
rMotorMsg = ros2message(rMotorPub);

% Anti-clockwise rotation
% lMotorMsg.data = -100;
% rMotorMsg.data = 100;

% Clockwise rotation
% lMotorMsg.data = 100;
% rMotorMsg.data = -100;

% Moving straight
% lMotorMsg.data = 100;
% rMotorMsg.data = 100;

% send(lMotorPub,lMotorMsg);
% send(rMotorPub,rMotorMsg);

%% Services
client = ros2svcclient(my_node,"/RP_emergencyStop","test_msgs/BasicTypes");
requestMsg = ros2message(client);
requestMsg.string_value = 'enable';     % 'disable' otherwise

%% Navigate the maze
runTime = 70;

tic
while 1

    if toc >= runTime
        [response,status,statusText] = call(client,requestMsg,"Timeout",3);
        break;
    end

    frontRangeMsg = receive(frontRangeSub);
    leftRangeMsg = receive(leftRangeSub);
    rightRangeMsg = receive(rightRangeSub);

    frontDist = frontRangeMsg.data;
    leftDist = leftRangeMsg.data;
    rightDist = rightRangeMsg.data;

    if frontDist <0.6 && leftDist <1
        leftMotor = 100;
        rightMotor = -100;

    elseif frontDist <0.6 && rightDist <1
        leftMotor = -100;
        rightMotor = 100;
    else
        leftMotor = 100;
        rightMotor = 100;
    end

    lMotorMsg.data = leftMotor;
    rMotorMsg.data = rightMotor;

    % To block moving robot
    % lMotorMsg.data = 0;
    % rMotorMsg.data = 0;

    send(lMotorPub,lMotorMsg);
    send(rMotorPub,rMotorMsg);

    pause(0.5);
end


%% End of Program
myRobot.disconnect;