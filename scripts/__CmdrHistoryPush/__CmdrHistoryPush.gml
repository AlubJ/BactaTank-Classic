// Feather disable all

function __CmdrHistoryPush(_command, _memento)
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        while (array_length(__history) > __position)
        {
            __CmdrHistoryDispose(array_pop(__history));
        }
        
        var _id = __nextId;
        __nextId++;
        
        array_push(__history, { command: _command, memento: _memento, id: _id });
        __position = array_length(__history);
        
        while (array_length(__history) > CMDR_HISTORY_LIMIT)
        {
            __CmdrHistoryDispose(__history[0]);
            array_delete(__history, 0, 1);
            __position--;
        }
    }
}