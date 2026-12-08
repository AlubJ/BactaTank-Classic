// Feather disable all

function UISetTooltipsEnabled(_enabled)
{
    static _system = __UISystem();
    _system.__tooltips = _enabled;
}