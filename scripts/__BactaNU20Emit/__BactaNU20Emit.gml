// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20Emit(_tag, _type, _size, _table, _fields, _align = 4)
{
    return __EmitObject(_tag, {
        kind: "fields",
        type: _type,
        size: _size,
        table: _table,
        fields: _fields,
        align: _align
    });
}
