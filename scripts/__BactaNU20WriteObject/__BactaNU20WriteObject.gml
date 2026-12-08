// Feather disable all

/// @self BactaNU20
function __BactaNU20WriteObject(_object)
{
    switch (_object.kind)
    {
        case "fields":
        {
            __WriteFields(_object.offset, _object.table ?? [  ], _object.fields, _object.size);
            break;
        }
        case "pointers":
        {
            __WritePointerArray(_object.offset, _object.fields);
            break;
        }
        case "data":
        {
            buffer_jump(__write.buffer, _object.offset);
            
            var _values = _object.fields;
            
            var _i = 0;
            repeat (array_length(_values))
            {
                buffer_write(__write.buffer, _object.dataType, _values[_i]);
                _i++;
            }
            
            buffer_jump(__write.buffer, 0);
            break;
        }
    }
}