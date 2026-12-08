// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20Register(_type, _offset, _size, _fields, _table = undefined)
{
    var _object = {
        type: _type,
        offset: _offset,
        size: _size,
        fields: _fields,
        table: _table
    };
    
    if (_size <= 0)
    {
        return _object;
    }
    
    var _key = string(_offset);
    var _existing = __registry.table[$ _key];
    
    if (_existing != undefined)
    {
        if (_existing.type != _type)
        {
            __BactaFail($"{_type} at {_offset} already registered as {_existing.type}.");
        }
        
        return _existing;
    }
    
    array_push(__registry.objects, _object);
    __registry.table[$ _key] = _object;
    
    return _object;
}