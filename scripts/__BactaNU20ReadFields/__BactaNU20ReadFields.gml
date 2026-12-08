// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadFields(_offset, _size, _table)
{
    var _out = {  };
    var _cursor = 0;
    var _length = array_length(_table);
    
    var _i = 0;
    repeat (_length + 1)
    {
        var _field = (_i < _length) ? _table[_i] : undefined;
        var _end   = (_field != undefined) ? _field.offset : _size;
        
        if (_end > _cursor)
        {
            __ReadGap(_offset, _cursor, _end, _out);
        }
        
        if (_field == undefined)
        {
            break;
        }
        
        var _count = _field[$ "count"] ?? 1;
        var _value;
        
        if (_field.type == "ptr")
        {
            var _target = __Ptr(_offset + _field.offset);
            
            if (_target == undefined)
            {
                __BactaTrace($"Field {_field.name} at {_offset + _field.offset} is not in PNTR.");
            }
            
            _value = _target ?? 0;
            _cursor = _field.offset + 4;
        }
        else
        {
            buffer_jump(__file.nu20Buffer, _offset + _field.offset);
            
            if (_count == 1)
            {
                _value = buffer_read(__file.nu20Buffer, _field.type);
            }
            else
            {
                _value = array_create(_count, 0);
                
                var _j = 0;
                repeat (_count)
                {
                    _value[_j] = buffer_read(__file.nu20Buffer, _field.type);
                    _j++;
                }
            }
            
            _cursor = _field.offset + buffer_sizeof(_field.type) * _count;
        }
        
        _out[$ _field.name] = _value;
        
        _i++;
    }
    
    buffer_jump(__file.nu20Buffer, 0);
    
    return _out;
}
