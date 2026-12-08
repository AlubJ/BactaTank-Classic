// Feather disable all

function __BactaFail(_message)
{
    LaunchLog($"[BactaTank] Failed: {_message}");
    throw { message: _message };
}