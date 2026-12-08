// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20DefineBlock(_tag, _headerSize = 8, _filler = 0, _untagged = false)
{
    var _block = {
        tag: _tag,
        headerSize: _headerSize,
        filler: _filler,
        untagged: _untagged,
        objects: [  ],
        offset: -1,
        size: 0,
        header: undefined,
    };
    
    __export.blocks[$ _tag] = _block;
    array_push(__export.order, _tag);
    
    return _block;
}
