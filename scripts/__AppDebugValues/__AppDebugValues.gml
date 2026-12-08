/// @ignore
function __AppDebugValues(_id, _struct, _keys = undefined)
{
    if (!is_struct(_struct))
    {
        ImGuiTextDisabled("Unavailable");
        return;
    }
    
    if (_keys == undefined)
    {
        _keys = struct_get_names(_struct);
        array_sort(_keys, true);
    }
    
    if (!ImGuiBeginTable(_id, 2, ImGuiTableFlags.RowBg | ImGuiTableFlags.SizingStretchProp))
    {
        return;
    }
    
    var _i = 0;
    repeat (array_length(_keys))
    {
        var _key = _keys[_i];
        
        ImGuiTableNextRow();
        ImGuiTableSetColumnIndex(0);
        ImGuiTextDisabled(_key);
        ImGuiTableSetColumnIndex(1);
        ImGuiText(__AppDebugFormat(_key, _struct[$ _key]));
        
        _i++;
    }
    
    ImGuiEndTable();
}