// Feather disable all

function __BactaVertexDecode(_buffer, _vertexCount, _layout)
{
    var _attributes = __BactaVertexAttributes();
    var _names = struct_get_names(_attributes);
    var _out = {  };
    
    var _i = 0;
    repeat (array_length(_names))
    {
        var _attribute = _attributes[$ _names[_i]];
        var _array = array_create(_vertexCount * _attribute.width, 0);
        
        var _v = 0;
        repeat (_vertexCount)
        {
            var _c = 0;
            repeat (_attribute.width)
            {
                _array[@ _v * _attribute.width + _c] = _attribute.defaults[_c];
                _c++;
            }
            
            _v++;
        }
        
        _out[$ _names[_i]] = _array;
        _i++;
    }
    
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
                var _array = _out[$ _part[0]];
                var _base = _v * _attributes[$ _part[0]].width;
                
                var _c = 0;
                repeat (_part[1])
                {
                    var _index = (_element.order != undefined) ? _element.order[_c] : _c;
                    _array[@ _base + _index] = __BactaVertexRead(_buffer, _element.codec);
                    _c++;
                }
                
                _p++;
            }
            
            _e++;
        }
        
        _v++;
    }
    
    buffer_jump(_buffer, 0);
    return _out;
}