// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20GetObjects(_type)
{
    var _out = [  ];
    
    var _i = 0;
    repeat (array_length(__registry.objects))
    {
        var _object = __registry.objects[_i];
        
        if (_object.type == _type)
        {
            array_push(_out, _object.fields);
        }
        
        _i++;
    }
    
    return _out;
}
