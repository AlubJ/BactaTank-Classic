// Feather disable all

/// @self BactaNU20
function __BactaNU20EmitMeshes(_model)
{
    var _meshes = _model.__meshes;
    var _table = __GetGeometryFields();
    var _hasShapes = (__file.version >= 2);
    var _groups = {  };
    
    __export.geometries = array_create(array_length(_meshes), undefined);
    __export.geometryList = [  ];
    __encode.vertexBuffers = [  ];
    __encode.indices = [  ];
    
    var _n = 0;
    repeat (array_length(__export.meshOrder))
    {
        var _i = __export.meshOrder[_n];
        var _mesh = _meshes[_i];
        var _material = _model.__materials[__encode.meshMaterials[_i]];
        var _format = _material.GetVertexFormat();
        var _layout = _material.GetVertexLayout();
        var _buffer = __encode.meshBuffers[_i];
        var _stride = _layout.stride;
        var _key = string(_format) + "_" + string(_stride);
        
        var _group = _groups[$ _key];
        
        if (_group == undefined)
        {
            _group = {
                index: array_length(__encode.vertexBuffers),
                buffers: [  ],
                vertexCount: 0
            };
            
            _groups[$ _key] = _group;
            array_push(__encode.vertexBuffers, _group);
        }
        
        var _vertexOffset = _group.vertexCount;
        _group.vertexCount += _mesh.vertexCount;
        
        if (_buffer != undefined && _mesh.vertexCount > 0)
        {
            array_push(_group.buffers, { buffer: _buffer, size: _mesh.vertexCount * _stride });
        }
        
        var _indexOffset = array_length(__encode.indices);
        __encode.indices = array_concat(__encode.indices, _mesh.indices);
        
        // Geometry
        var _fields = __FieldsFromEntity(_mesh, _table);
        var _dynamicCount = _hasShapes ? array_length(_mesh.dynamicBuffers) : 0;
        
        _fields.vertexStride = _stride;
        _fields.triangleCount = max(array_length(_mesh.indices) - 2, 0);
        _fields.vertexOffset = _vertexOffset;
        _fields.vertexCount = _mesh.vertexCount;
        _fields.indexOffset = _indexOffset;
        _fields.indexBuffer = 0;
        _fields.vertexBuffer = _group.index;
        
        if (_hasShapes)
        {
            _fields.dynamicBufferCount = _dynamicCount;
        }
        
        var _geometry = __Emit("CDAT", "geometry", __GetGeometrySize(), _table, _fields);
        __export.geometries[_i] = _geometry;
        array_push(__export.geometryList, _geometry);
        
        if (_dynamicCount > 0)
        {
            var _targets = array_create(_dynamicCount, 0);
            _fields.dynamicBuffers = __Ref(__EmitPointers("CDAT", "dynamicBuffersArray", _targets));
            
            var _j = 0;
            repeat (_dynamicCount)
            {
                var _values = _mesh.dynamicBuffers[_j];
                
                if (array_length(_values) > 0)
                {
                    _targets[@ _j] = __Ref(__EmitData("CDAT", "dynamicBuffer", _values, buffer_f32));
                }
                
                _j++;
            }
        }
        
        _n++;
    }
}