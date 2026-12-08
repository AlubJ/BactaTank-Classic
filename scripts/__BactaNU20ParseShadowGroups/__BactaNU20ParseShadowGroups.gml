// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseShadowGroups(_offset)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    repeat (256)
    {
        var _group = __RegisterFields("shadowGroup", _offset, 0x10, _system.__nu20ShadowGroupFields);
        
        __RegisterData("shadowEllipses", _group.ellipses, _group.ellipseCount * 0x30);
        __RegisterData("shadowCylinders", _group.cylinders, _group.cylinderCount * 0x40);
        
        if (_group.bone == 0xFF)
        {
            break;
        }
        
        _offset += 0x10;
    }
}