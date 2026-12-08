// Feather disable all

function CmdrHistoryGetCount()
{
    static _system = __CmdrSystem();
    return array_length(_system.__history);
}