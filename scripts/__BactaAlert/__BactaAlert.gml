// Feather disable all

function __BactaAlert(_string)
{
    static _system = __BactaSystem();
    
    array_push(_system.__alerts, _string);
    LaunchLog($"[BactaTank] Alert: {_string}");
}