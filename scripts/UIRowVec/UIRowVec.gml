// Feather disable all

///
/// Drag row for an array of 2, 3 or 4 floats.
///
function UIRowVec(_label, _array, _speed = 1, _min = 0, _max = 0, _format = "%.3f", _default = undefined)
{
    static __scratch = [  ];
    
    var _count = array_length(_array);
    
    if (_count < 2 || _count > 4)
    {
        __UIError($"UIRowVec supports arrays of 2 to 4 values, got {_count}.");
    }
    
    array_resize(__scratch, _count);
    array_copy(__scratch, 0, _array, 0, _count);
    
    __UIRowBegin(_label, _default != undefined);
    
    switch (_count)
    {
        case 2:
            ImGuiDragFloat2("##v", __scratch, _speed, _min, _max, _format);
            break;
        case 3:
            ImGuiDragFloat3("##v", __scratch, _speed, _min, _max, _format);
            break;
        case 4:
            ImGuiDragFloat4("##v", __scratch, _speed, _min, _max, _format);
            break;
    }
    
    var _edited = ImGuiIsItemEdited();
    var _committed = ImGuiIsItemDeactivatedAfterEdit();
    
    var _result = _array;
    
    if (_edited)
    {
        if (_max > _min)
        {
            var _i = 0;
            repeat (_count)
            {
                __scratch[_i] = clamp(__scratch[_i], _min, _max);
                _i++;
            }
        }
        
        _result = array_create(_count, 0)
        array_copy(_result, 0, __scratch, 0, _count);
    }
    
    return __UIRowEnd(_result, _edited, _committed, _default);
}