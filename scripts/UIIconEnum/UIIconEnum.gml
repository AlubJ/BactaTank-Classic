// Feather disable all

function UIIconEnum(_id, _icon, _tooltip, _value, _count, _labels = undefined)
{
    if (_count < 1)
    {
        __UIError("UIIconEnum needs a count of at least 1.");
    }
    
    var _current = clamp(floor(_value), 0, _count - 1);
    
    var _clicked = __UIIconButtonCore(_id, _icon, _current);
    
    if (ImGuiIsItemHovered())
    {
        UITooltip((_labels == undefined) ? _tooltip : $"{_tooltip}: {_labels[_current]}");
    }
    
    return _clicked ? ((_current + 1) % _count) : _value;
}