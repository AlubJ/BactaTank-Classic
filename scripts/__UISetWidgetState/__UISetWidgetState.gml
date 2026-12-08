// Feather disable all

function __UISetWidgetState(_edited, _committed, _reset = false, _rightClicked = false)
{
    static _system = __UISystem();
    
    with (_system)
    {
        __widgetEdited = _edited;
        __widgetCommitted = _committed;
        __widgetReset = _reset;
        __widgetRightClicked = _rightClicked;
    }
}