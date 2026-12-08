// Feather disable all

function UIRowColor(_label, _rgba, _default = undefined, _flags = ImGuiColorEditFlags.None)
{
    static _color = new ImColor(0, 0, 0, 1);
    
    _color.r = _rgba[0] * 255;
    _color.g = _rgba[1] * 255;
    _color.b = _rgba[2] * 255;
    _color.a = _rgba[3];
    
    __UIRowBegin(_label, _default != undefined);
    
    ImGuiColorEdit4("##v", _color, _flags);
    
    var _edited = ImGuiIsItemEdited();
    var _committed = ImGuiIsItemDeactivatedAfterEdit();
    
    var _result = _rgba;
    
    if (_edited)
    {
        _result = [ _color.r / 255, _color.g / 255, _color.b / 255, _color.a ];
    }
    
    return __UIRowEnd(_result, _edited, _committed, _default);
}