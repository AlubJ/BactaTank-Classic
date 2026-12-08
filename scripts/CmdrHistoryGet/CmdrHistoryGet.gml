// Feather disable all

function CmdrHistoryGet(_index)
{
    static _system = __CmdrSystem();
    
    if (_index < 0 || _index >= array_length(_system.__history))
    {
        return undefined;
    }
    
    return _system.__history[_index];
}