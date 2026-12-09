// Feather disable all

function AppSelectionClick(_type, _index, _rightClick = false)
{
    static _system = __AppSystem();
    
    var _multiple = (AppSelectionGetType() == _type && AppResourceHasAction(_type, "remove"));
    
    // i can't get this to work right
    //if (!_rightClick)
    //{
    //    AppInspectorFocus();
    //}
    
    with (_system)
    {
        if (_rightClick)
        {
            if (_multiple && array_contains(__selectedIndices, _index))
            {
                __selectedItem = $"model:{_type}:{_index}";
            }
            else
            {
                AppSelectionSet($"model:{_type}:{_index}");
            }
            
            return;
        }
        
        if (_multiple && keyboard_check(vk_shift) && __selectionAnchor >= 0)
        {
            var _from = min(__selectionAnchor, _index);
            
            __selectedIndices = array_create(abs(_index - __selectionAnchor) + 1, 0);
            
            var _i = 0;
            repeat (array_length(__selectedIndices))
            {
                __selectedIndices[_i] = _from + _i;
                _i++;
            }
            
            __selectedItem = $"model:{_type}:{_index}";
            __AppSelectionHistoryPush(__selectedItem);
            return;
        }
        
        if (_multiple && keyboard_check(vk_control))
        {
            var _at = array_get_index(__selectedIndices, _index);
            
            if (_at < 0)
            {
                array_push(__selectedIndices, _index);
                __selectedItem = $"model:{_type}:{_index}";
            }
            else if (array_length(__selectedIndices) > 1)
            {
                array_delete(__selectedIndices, _at, 1);
                __selectedItem = $"model:{_type}:{array_last(__selectedIndices)}";
            }
            
            __selectionAnchor = _index;
            __AppSelectionHistoryPush(__selectedItem);
            return;
        }
        
        AppSelectionSet($"model:{_type}:{_index}");
    }
}