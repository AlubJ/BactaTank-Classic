// Feather disable all

function AppDisplayApply(_antiAliasing = undefined)
{
    _antiAliasing ??= ReggieGet("display", "antiAliasing");
    
    if (_antiAliasing > 0 && (display_aa & _antiAliasing) == 0)
    {
        _antiAliasing = 0;
    }
    
    display_reset(_antiAliasing, ReggieGet("display", "vsync"));
}