function exampleHelperROSValetVehicleCallback(msg,vehicle, valet)
% exampleHelperROSValetVehicleCallback callback for the vehicle node

% Copyright 2019 The MathWorks, Inc.

steeringAngle = msg.Data;

dirMsg = vehicle.DirSub.LatestMessage;
direction = dirMsg.Data;

% Update driving direction for the simulator
updateDrivingDirection(valet.vehicleSim, direction);

accelMsg = vehicle.AccelSub.LatestMessage;
accelCmd = accelMsg.Data;
decelMsg = vehicle.DecelSub.LatestMessage;
decelCmd = decelMsg.Data;

% Simulate the vehicle using the controller outputs
drive(valet.vehicleSim, accelCmd, decelCmd, steeringAngle);

% Get current pose and velocity of the vehicle
currentPose  = getVehiclePose(valet.vehicleSim);
currentVel   = getVehicleVelocity(valet.vehicleSim);

curPoseMsg = getROSMessage(vehicle.CurPosePub.MessageType);
curPoseMsg.X = currentPose(1);
curPoseMsg.Y = currentPose(2);
curPoseMsg.Theta = currentPose(3);
send(vehicle.CurPosePub, curPoseMsg);

curVelMsg = getROSMessage(vehicle.CurVelPub.MessageType);
curVelMsg.Data = currentVel;
send(vehicle.CurVelPub, curVelMsg);
end
