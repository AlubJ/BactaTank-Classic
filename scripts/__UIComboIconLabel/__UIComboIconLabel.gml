// Feather disable all

function __UIComboIconLabel(_x, _y, _height, _icon, _text)
{
    var _list = ImGuiGetWindowDrawList();
    var _textX = _x;
    
    if (_icon != undefined)
    {
        var _sprite = UIIconGet(_icon);
        var _iconW = sprite_get_width(_sprite);
        var _iconH = sprite_get_height(_sprite);
        var _iconY = _y + (_height - _iconH) * 0.5;
        
        ImGuiDrawListAddImage(_list, _sprite, 0, _x, _iconY, _x + _iconW, _iconY + _iconH);
        
        _textX += _iconW + 6;
    }
    
    ImGuiDrawListAddText(_list, _textX, _y + (_height - ImGuiGetTextLineHeight()) * 0.5, _text, ImGuiGetStyleColor(ImGuiCol.Text));
}