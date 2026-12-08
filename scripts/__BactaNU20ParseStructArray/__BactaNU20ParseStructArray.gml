// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ParseStructArray(_type, _offset, _count, _stride, _table)
{
    var _out = [  ];
    
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset) || _count <= 0)
    {
        return _out;
    }
    
    var _i = 0;
    repeat (_count)
    {
        var _element = _offset + _i * _stride;
        array_push(_out, __RegisterFields(_type, _element, _stride, _table));
        
        _i++;
    }
    
    return _out;
}
