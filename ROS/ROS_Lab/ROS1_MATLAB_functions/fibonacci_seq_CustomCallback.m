%% (2) Custom Callback for a ROS Action Server Using the Predefined Callback Framework
% Here the action server callback is made using 
% rosActionServerExecuteGoalFcn

% rosActionServerExecuteGoalFcn provides a predefined callback framework 
% for use as the goal execution callback in a ROS action server
clear
% Store the first two terms 0 and 1 in shared object
fibSequence = int32([0 1]);

% Create the callback
cb = rosActionServerExecuteGoalFcn(IsGoalReachedFcn=@isGoalReached,...
        StepExecutionFcn=@nextFibNumber,...
        CreateFeedbackFcn=@assignUserDataToMessage,...
        CreateSuccessfulResultFcn=@assignUserDataToMessage,...
        StepDelay=0.2,...
        UserData=fibSequence);

% using the custom callback, we create the action server
server = rosactionserver("/fibonacci","actionlib_tutorials/Fibonacci",ExecuteGoalFcn=cb,DataFormat="struct");

% we then create the action client and send the goal to the server
client = rosactionclient("/fibonacci","actionlib_tutorials/Fibonacci",DataFormat="struct");
goal = rosmessage(client);
goal.Order = int32(10);
result = sendGoalAndWait(client,goal);
result.Sequence
clear

%% Supporting functions for (2)

% The function isGoalReached checks whether the goal is reached. In this 
% case, it checks whether the number of terms in the calculated Fibonacci 
% sequence exceeds the goal from the client.

function status = isGoalReached(sharedObj,goal) 
    status = numel(sharedObj.UserData) >= goal.Order;
end

% The function nextFibNumber is the step execution function that calculates 
% the next term in the sequence in every iteration towards goal execution.

function nextFibNumber(sharedObj,~)
    sharedObj.UserData(end+1) = sharedObj.UserData(end-1) + sharedObj.UserData(end);
end

% The function assignUserDataToMessage assigns the current sequence to the 
% appropriate field in the result message. In this specific case of Fibonacci 
% action, the feedback message also uses the same field, Sequence as the 
% result message. Hence, this function can be used for both creating a 
% feedback message and result message to the client.

function msg = assignUserDataToMessage(sharedObj,msg)
    msg.Sequence = sharedObj.UserData;
end
