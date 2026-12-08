// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20EmitItem(_type, _id)
{
    var _fields = __BactaFieldsBlank(_system.__nu20DisplayItemFields);
    _fields.itemType = _type;
    _fields.itemId = _id;
    
    var _object = __Emit("CDAT", "displayItem", 0x10, _system.__nu20DisplayItemFields, _fields);
    _object.index = array_length(__export.items);
    array_push(__export.items, _object);
    
    return _object;
}
