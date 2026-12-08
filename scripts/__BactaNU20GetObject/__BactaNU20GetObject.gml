// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20GetObject(_offset)
{
    if (_offset == undefined || _offset == 0)
    {
        return undefined;
    }
    
    var _object = __registry.table[$ string(_offset)];
    
    return (_object == undefined) ? undefined : _object.fields;
}
