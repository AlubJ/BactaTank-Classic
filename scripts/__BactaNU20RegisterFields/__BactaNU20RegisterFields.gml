// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20RegisterFields(_type, _offset, _size, _table)
{
    var _fields = __ReadFields(_offset, _size, _table);
    __Register(_type, _offset, _size, _fields, _table);
    
    return _fields;
}
