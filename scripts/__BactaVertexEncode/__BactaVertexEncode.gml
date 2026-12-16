// Feather disable all

function __BactaVertexEncode(_vertices, _vertexCount, _layout)
{
    var _attributes = __BactaVertexAttributes();
    var _buffer = buffer_create(max(_vertexCount * _layout.stride, 1), buffer_fixed, 1);
    var _elements = _layout.elements;
    
    var _v = 0;
    repeat (_vertexCount)
    {
        var _e = 0;
        repeat (array_length(_elements))
        {
            var _element = _elements[_e];
            buffer_jump(_buffer, _v * _layout.stride + _element.offset);
            
            var _p = 0;
            repeat (array_length(_element.parts))
            {
                var _part = _element.parts[_p];
                var _attribute = _attributes[$ _part[0]];
                var _array = _vertices[$ _part[0]];
                var _base = _v * _attribute.width;
                
                var _c = 0;
                repeat (_part[1])
                {
                    var _index = (_element.order != undefined) ? _element.order[_c] : _c;
                    var _value = (_array != undefined) ? _array[_base + _index] : _attribute.defaults[_index];
                    __BactaVertexWrite(_buffer, _element.codec, _value);
                    _c++;
                }
                
                _p++;
            }
            
            _e++;
        }
        
        _v++;
    }
    
    buffer_jump(_buffer, 0);
    return _buffer;
}