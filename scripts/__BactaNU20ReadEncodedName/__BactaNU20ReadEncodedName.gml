// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadEncodedName(_target)
{
    if (_target == undefined || _target == 0)
    {
        return "";
    }
    
    return __ReadString(0x2C + (_target & 0xFFFF));
}
