function __UITreeFramePaddingX()
{
    static _system = __UISystem();
    
    if (_system.__currentTheme != undefined)
    {
        var _padding = _system.__themes[$ _system.__currentTheme][$ "FramePadding"];
        if (is_array(_padding)) return _padding[0];
    }
    
    return 4;
}