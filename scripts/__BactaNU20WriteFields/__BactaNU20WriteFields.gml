// Feather disable all

function __BactaNU20WriteFields(_offset, _table, _fields, _size = -1)
{
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        var _value = _fields[$ _field.name];
        
        if (_field.type == "ptr")
        {
            __WritePointer(_offset + _field.offset, _value);
        }
        else
        {
            var _count = _field[$ "count"] ?? 1;
            buffer_jump(__write.buffer, _offset + _field.offset);
            
            if (_count == 1)
            {
                buffer_write(__write.buffer, _field.type, _value);
            }
            else
            {
                var _j = 0;
                repeat (_count)
                {
                    buffer_write(__write.buffer, _field.type, _value[_j]);
                    _j++;
                }
            }
            
            buffer_jump(__write.buffer, 0);
        }
        
        _i++;
    }
    
    var _names = struct_get_names(_fields);
    var _dropped = 0;
    
    _i = 0;
    repeat (array_length(_names))
    {
        var _name = _names[_i];
        var _prefix = string_copy(_name, 1, 4);
        
        if (_prefix == "unk_")
        {
            var _at = BactaFromHex(string_delete(_name, 1, 4));
            var _bytes = _fields[$ _name];
            var _length = array_length(_bytes);
            
            // don't overwrite the field please
            if (_size >= 0 && _at + _length > _size)
            {
                var _keep = max(0, _size - _at);
                _dropped += _length - _keep;
                
                var _trimmed = array_create(_keep, 0);
                array_copy(_trimmed, 0, _bytes, 0, _keep);
                _bytes = _trimmed;
            }
            
            if (array_length(_bytes) > 0)
            {
                __WriteBytes(_offset + _at, _bytes);
            }
        }
        else if (_prefix == "ptr_")
        {
            var _at = BactaFromHex(string_delete(_name, 1, 4));
            
            if (_size >= 0 && _at + 4 > _size)
            {
                _dropped += 4;
            }
            else
            {
                __WritePointer(_offset + _at, _fields[$ _name]);
            }
        }
        
        _i++;
    }
    
    if (_dropped > 0)
    {
        LaunchLog($"[Export] Skipped {_dropped} bytes of unmapped data past the end of the {_size}-byte object at {_offset}");
    }
}