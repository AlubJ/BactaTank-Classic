// Feather disable all

function UIThemeGetCurrent()
{
    static _system = __UISystem();
    
    with (_system)
    {
        return __currentTheme;
    }
}