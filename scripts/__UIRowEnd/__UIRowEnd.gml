// Feather disable all

function __UIRowEnd(_value, _edited, _committed, _default)
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _reset = false;
        
        if (_system.__rowResetRequested && _default != undefined)
        {
            _value = is_array(_default) ? variable_clone(_default) : _default;
            _edited = true;
            _committed = true;
            _reset = true;
        }
        
        __UISetWidgetState(_edited, _committed, _reset, __rowRightClicked);
        
        if (__rowDisabled)
        {
            ImGuiEndDisabled();
            __rowDisabled = false;
        }
        
        ImGuiPopID();
        
        return _value;
    }
}