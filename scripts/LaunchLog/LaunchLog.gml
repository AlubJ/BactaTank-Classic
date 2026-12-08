// Feather disable all

function LaunchLog(_text)
{
    static _history = __LaunchLogHistory();
    
    _text = string(_text);
    
    show_debug_message(_text);
    
    if (LaunchConsoleIsOpen())
    {
        LaunchConsoleLog(_text);
    }
    
    array_push(_history.lines, { time: current_time, text: _text, search: string_lower(_text) });
    
    if (array_length(_history.lines) > _history.limit)
    {
        array_delete(_history.lines, 0, 1);
    }
}