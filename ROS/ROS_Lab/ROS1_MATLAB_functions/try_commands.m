clear
close all
clc

rosinit                     %inizializza il server di ROS
exampleHelperROSCreateSampleNetwork


rosnode list                % Lista dei nodi
rostopic list               % Lista dei topic

rosnode info /node_1        % Info sul node_1
rostopic info /pose         % Info sul topic pose
rostopic type /pose         % Info su struttura del messagggio

% rostopic echo /pose         % Stampa attività topic (Ctrl+C to stop)

%% Subscriber
laser = rossubscriber("/scan","DataFormat","struct");
[scandata, status, statustext] = receive(laser,10);          % receive(node,timeout)

figure(1)
rosPlot(scandata,"MaximumRange",7);

% Subscriber using Callback
robotPose = rossubscriber("/pose",@exampleHelperROSPoseCallback,"DataFormat","struct");
global pos  orient

%% Publisher
chatterpub = rospublisher("/chatter", "std_msgs/String","DataFormat","struct");

% Message definition
chattermsg = rosmessage(chatterpub);
chattermsg.Data = 'Hello';

%subscriber definition
chattersub = rossubscriber("/chatter",@exampleHelperROSChatterCallback,"DataFormat","struct");

% Sending the message
send(chatterpub,chattermsg)
pause(2)
chattersub.LatestMessage


%% Messages
posesub = rossubscriber("/pose", @exampleHelperROSPoseCallback,"DataFormat","struct");
posedata = receive(posesub,10);

X = posedata.Linear.X;
posedata.Angular;

% Custom ROS message
twist = rosmessage("geometry_msgs/Twist", "DataFormat","struct");
twist.Linear.Y = 5;
twist.Angular.X = 0.2;

% Save Data from messages
save("posedata.mat", "posedata");

%% Special message type
load("specialROSMessageData.mat");

% Images
img
imageFormatted = rosReadImage(img);
figure(2)
imshow(imageFormatted)

% Octomap
octomap
occupancy3D = rosReadOccupancyMap3D(octomap);
figure(3)
show(occupancy3D)

% Occupancy grid
mapMsg
occupancy2D = rosReadOccupancyGrid(mapMsg);
figure(4)
show(occupancy2D)

%% Services
rosservice list
rosmsg show roscpp_tutorials/TwoIntsRequest
rosmsg show roscpp_tutorials/TwoIntsResponse

sumserver = rossvcserver("/sum","roscpp_tutorials/TwoInts", ...
    @exampleHelperROSSumCallback,"DataFormat","struct");

sumclient = rossvcclient("/sum","DataFormat","struct");
sumreq = rosmessage(sumclient);
sumreq.A = int64(9);
sumreq.B = int64(5);

if isServerAvailable(sumclient)
    sumresp = call(sumclient,sumreq,"Timeout",3);
    disp(sumresp);
else
    error("Service server not available on network")
end

%% Parameter Server
ptree = rosparam;
set(ptree,'ROBOT_IP','192.168.1.1');
set(ptree, '/robot2/ROBOT_IP','192.168.0.5');
set(ptree,'MAX_SPEED',1.5);
set(ptree,"/robot2/MAX_SPEED",0.9);
set(ptree,"/robot2/robot_name","Kam1");
set(ptree,"/robot3/robot_name","Nami");

rosparam list
get(ptree,"/robot2/ROBOT_IP")           % Per vedere le informazioni settate
v_max = get(ptree,"/MAX_SPEED");

del(ptree,'ROBOT_IP');                  % Elimina un parametro
rosparam list
res = search(ptree,'/robot2');          % Cerca parametro

rosshutdown