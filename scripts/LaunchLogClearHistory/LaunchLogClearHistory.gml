// Feather disable all

function LaunchLogClearHistory()
{
    static _history = __LaunchLogHistory();
    
    array_resize(_history.lines, 0);
}