function emptyMsg = getROSMessage(msgType)
persistent msgMap
if isempty(msgMap)
    msgMap = containers.Map;
end

if isKey(msgMap,msgType)
    emptyMsg = msgMap(msgType);
else
    emptyMsg = rosmessage(msgType);
    msgMap(msgType) = emptyMsg;
end