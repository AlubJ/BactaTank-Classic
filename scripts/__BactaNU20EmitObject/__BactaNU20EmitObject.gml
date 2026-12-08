// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20EmitObject(_tag, _object)
{
    var _block = __export.blocks[$ _tag];
    
    if (_block == undefined)
    {
        __BactaFail($"Export block {_tag} isn't defined.");
    }
    
    _object.block = _tag;
    _object.offset = -1;
    
    array_push(_block.objects, _object);
    
    return _object;
}
