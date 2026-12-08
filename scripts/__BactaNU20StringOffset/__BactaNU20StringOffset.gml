// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20StringOffset(_string)
{
    var _key = "_" + string(_string);
    var _offset = __export.strings.offsets[$ _key];
    
    if (_offset != undefined)
    {
        return _offset;
    }
    
    var _bytes = __export.strings.object.fields;
    _offset = array_length(_bytes);
    
    var _i = 1;
    repeat (string_byte_length(_string))
    {
        array_push(_bytes, string_byte_at(_string, _i));
        _i++;
    }
    
    array_push(_bytes, 0);
    __export.strings.offsets[$ _key] = _offset;
    
    return _offset;
}
