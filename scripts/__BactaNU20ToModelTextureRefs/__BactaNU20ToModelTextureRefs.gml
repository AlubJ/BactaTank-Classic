// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ToModelTextureRefs(_struct, _table)
{
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if ((_field[$ "ref"] ?? "") == "texture")
        {
            _struct[$ _field.name] = __GetTextureIndex(_struct[$ _field.name]);
        }
        
        _i++;
    }
}
