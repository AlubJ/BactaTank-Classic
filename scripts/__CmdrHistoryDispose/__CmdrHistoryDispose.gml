// Feather disable all

///
/// Free a history entry.
///
function __CmdrHistoryDispose(_entry)
{
    var _memento = _entry.memento;
    
    if (is_callable(_memento[$ "destroy"]))
    {
        _memento.destroy();
    }
}