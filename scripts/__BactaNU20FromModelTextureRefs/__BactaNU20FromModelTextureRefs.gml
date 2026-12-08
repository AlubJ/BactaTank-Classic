// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20FromModelTextureRefs(_struct, _table)
{
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if ((_field[$ "ref"] ?? "") == "texture")
        {
            var _index = _struct[$ _field.name];
            
            if (_index >= array_length(__export.slotOfTexture))
            {
                __BactaFail($"{_field.name} points to a non-existent texture {_index}.");
                _index = -1;
            }
            
            _struct[$ _field.name] = (_index < 0) ? -1 : __export.slotOfTexture[_index];
        }
        
        _i++;
    }
}
