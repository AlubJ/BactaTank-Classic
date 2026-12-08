// Feather disable all

function UIIconButton(_id, _icon, _tooltip = "", _frame = 0)
{
    var _clicked = __UIIconButtonCore(_id, _icon, _frame);
    
    UITooltip(_tooltip);
    
    return _clicked;
}