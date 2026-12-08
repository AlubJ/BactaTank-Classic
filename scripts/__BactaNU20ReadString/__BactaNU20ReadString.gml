// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadString(_offset)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return "";
    }
    
    buffer_jump(__file.nu20Buffer, _offset);
    var _string = buffer_read(__file.nu20Buffer, buffer_string);
    buffer_jump(__file.nu20Buffer, 0);
    
    return _string;
}
