function ret = getLatestValidMessage(sub, timeout)
% GETLATESTVALIDMESSAGE Waits for a non-empty valid message to arrive on a
% subscriber with a default timeout of 10 seconds.

if nargin < 2
    % wait 10s for valid non-empty message
    timeout = 10;
end
ts = tic;

while isempty(sub.LatestMessage)
    pause(0.1)
    if toc(ts) > timeout
        break;
    end
end
ret = sub.LatestMessage;