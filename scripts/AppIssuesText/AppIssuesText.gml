function AppIssuesText(_issues, _max = 10)
{
    var _count = array_length(_issues);
    var _text = "";
    
    var _i = 0;
    repeat (min(_count, _max))
    {
        _text += $"- {_issues[_i].message}\n";
        _i++;
    }
    
    if (_count > _max)
    {
        _text += $"\nand {_count - _max} more.";
    }
    
    return _text;
}