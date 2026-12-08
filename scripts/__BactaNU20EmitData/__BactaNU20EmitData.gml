// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20EmitData(_tag, _type, _values, _bufferType, _align = 4)
{
    return __EmitObject(_tag, {
        kind: "data",
        type: _type,
        size: array_length(_values) * buffer_sizeof(_bufferType),
        fields: _values,
        dataType: _bufferType,
        align: _align
    });
}
