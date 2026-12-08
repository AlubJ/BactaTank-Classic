// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20EmitPointers(_tag, _type, _targets, _align = 4)
{
    return __EmitObject(_tag, {
        kind: "pointers",
        type: _type,
        size: array_length(_targets) * 4,
        fields: _targets,
        align: _align
    });
}
