// Feather disable all

function __BactaVertexElementAdd(_elements, _offset, _codec, _parts, _semantic, _semanticIndex, _order = undefined)
{
    var _components = 0;
    
    var _i = 0;
    repeat (array_length(_parts))
    {
        _components += _parts[_i][1];
        _i++;
    }
    
    var _size = (_codec == "f32") ? 4 : ((_codec == "f16") ? 2 : 1);
    
    array_push(_elements, {
        offset: _offset,
        codec: _codec,
        components: _components,
        parts: _parts,
        semantic: _semantic,
        semanticIndex: _semanticIndex,
        order: _order,
    });
    
    return _offset + _size * _components;
}