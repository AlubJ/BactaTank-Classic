// Feather disable all

function __BactaNU20RenderStateFor(_state, _version)
{
    var _key = (_version >= 3) ? "ptr_000" : "ptr_008";
    
    if (is_struct(_state) && struct_exists(_state, _key))
    {
        return variable_clone(_state);
    }
    
    return (_version >= 3) ? { ptr_000: 0 } : { ptr_008: 0, ptr_010: 0 };
}