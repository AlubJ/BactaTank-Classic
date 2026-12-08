// Feather disable all

function LaunchLogGetHistory()
{
    static _history = __LaunchLogHistory();
    
    return _history.lines;
}