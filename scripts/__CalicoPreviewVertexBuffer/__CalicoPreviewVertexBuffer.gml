// Feather disable all

function __CalicoPreviewVertexBuffer(_mesh)
{
    static _system = __CalicoSystem();
    static _defaults = __BactaVertexAttributes();
    
    var _attributes = _system.__previewAttributes;
    var _attributeCount = array_length(_attributes);
    var _vertexCount = _mesh.vertexCount;
    var _vertices = _mesh.vertices;
    
    var _arrays = array_create(_attributeCount, undefined);
    var _widths = array_create(_attributeCount, 0);
    
    var _a = 0;
    repeat (_attributeCount)
    {
        var _name = _attributes[_a][0];
        var _array = _vertices[$ _name];
        
        _widths[_a] = _attributes[_a][1];
        _arrays[_a] = (is_array(_array) && array_length(_array) >= _vertexCount * _widths[_a]) ? _array : undefined;
        
        _a++;
    }
    
    var _buffer = buffer_create(_vertexCount * GXVertexFormatStride(_system.__previewFormat), buffer_fixed, 1);
    
    var _v = 0;
    repeat (_vertexCount)
    {
        _a = 0;
        repeat (_attributeCount)
        {
            var _values = _arrays[_a];
            var _width = _widths[_a];
            
            var _c = 0;
            
            if (_values != undefined)
            {
                var _base = _v * _width;
                
                repeat (_width)
                {
                    buffer_write(_buffer, buffer_f32, _values[_base + _c]);
                    _c++;
                }
            }
            else
            {
                var _default = _defaults[$ _attributes[_a][0]].defaults;
                
                repeat (_width)
                {
                    buffer_write(_buffer, buffer_f32, _default[_c]);
                    _c++;
                }
            }
            
            _a++;
        }
        
        _v++;
    }
    
    buffer_jump(_buffer, 0);
    return _buffer;
}