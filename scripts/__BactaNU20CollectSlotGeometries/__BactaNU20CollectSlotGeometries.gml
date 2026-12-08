// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20CollectSlotGeometries(_offset, _isArray, _out)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    if (!_isArray)
    {
        __CollectHSpecialGeometries(_offset, _out);
        return;
    }
    
    var _i = 0;
    repeat (__registry.root.boneCount)
    {
        __CollectHSpecialGeometries(__Ptr(_offset + _i * 4), _out);
        
        _i++;
    }
}
