// Feather disable all

function AppAlertsShow(_title, _alerts)
{
    var _count = array_length(_alerts);
    
    if (_count == 0)
    {
        return;
    }
    
    var _text = "";
    
    var _i = 0;
    repeat (min(_count, 10))
    {
        _text += $"- {_alerts[_i]}\n";
        _i++;
    }
    
    if (_count > 10)
    {
        _text += $"\nand {_count - 10} more, see the console for all of them.";
    }
    
    UIMessage(_title, _text);
}