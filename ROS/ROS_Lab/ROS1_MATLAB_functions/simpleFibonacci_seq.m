%% (1) Action server for Fibonacci sequence computation
% Here we create a simple ROS Action server and execute a goal

% we can use the @fibonacciExecution as a callback
cb = @fibonacciExecution; 
server = rosactionserver("/fibonacci","actionlib_tutorials/Fibonacci","ExecuteGoalFcn",cb,"DataFormat","struct");

% we create the action client and send the goal to the server to compute
% the Fibonacci sequence

client = rosactionclient("/fibonacci","actionlib_tutorials/Fibonacci","DataFormat","struct");
goal = rosmessage(client);
goal.Order = int32(10);
result = sendGoalAndWait(client,goal);
result.Sequence
clear

%% Callback function @fibonacciExecution for (1)

% The callback function fibbonacciExecution is executed every time the 
% server receives a goal execution request from the client. 
% This function checks if the goal has been preempted, executes the goal 
% and sends feedback to the client during goal execution.

function [result,success] = fibonacciExecution(src,goal,defaultFeedback,defaultResult)

    % Initialize variables
    success = true;
    result = defaultResult;
    feedback = defaultFeedback;
    feedback.Sequence = int32([0 1]);

    for k = 1:goal.Order-2
        % Check that the client has not canceled or sent a new goal
        if isPreemptRequested(src)
            success = false;
            break
        end

        % Send feedback to the client periodically
        feedback.Sequence(end+1) = feedback.Sequence(end-1) + feedback.Sequence(end);
        sendFeedback(src,feedback)
        
        % Pause to allow time to complete other callbacks (like client feedback)
        pause(0.2)
    end

    if success
        result.Sequence = feedback.Sequence;
    end

end
