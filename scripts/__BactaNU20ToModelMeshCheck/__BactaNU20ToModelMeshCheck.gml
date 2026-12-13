// Feather disable all

function __BactaNU20ToModelMeshCheck(_model)
{
    var _meshes = _model.__meshes;
    var _count = array_length(_meshes);
    
    var _empty = array_create(_count, false);
    
    var _i = 0;
    repeat (_count)
    {
        var _source = __data.meshes[_i];
        _empty[_i] = (_source.vertexBuffer == undefined || _source.geometry.vertexCount <= 0 || array_length(_source.indices) < 3);
        _i++;
    }
    
    var _uses = array_create(_count, 0);
    
    var _g = 0;
    repeat (array_length(_model.__gameModels))
    {
        var _entries = _model.__gameModels[_g].entries;
        
        var _e = array_length(_entries) - 1;
        repeat (array_length(_entries))
        {
            var _mesh = _entries[_e].mesh;
            
            if (_empty[_mesh])
            {
                _uses[_mesh]++;
                array_delete(_entries, _e, 1);
            }
            
            _e--;
        }
        
        _g++;
    }
    
    var _removed = 0;
    
    _i = 0;
    repeat (_count)
    {
        if (_empty[_i])
        {
            __BactaAlert($"Mesh {_i} has no vertices or triangles (it's probably dereferenced) and been removed along with the {_uses[_i]} game model entries that used it.");
            _removed++;
        }
        
        _i++;
    }
    
    var _used = array_create(_count, false);
    
    _g = 0;
    repeat (array_length(_model.__gameModels))
    {
        var _entries = _model.__gameModels[_g].entries;
        
        var _e = 0;
        repeat (array_length(_entries))
        {
            _used[_entries[_e].mesh] = true;
            _e++;
        }
        
        _g++;
    }
    
    var _map = array_create(_count, -1);
    var _keptMeshes = [  ];
    var _keptSources = [  ];
    var _dropped = 0;
    
    _i = 0;
    repeat (_count)
    {
        var _source = __data.meshes[_i];
        
        if (_used[_i])
        {
            _map[_i] = array_length(_keptMeshes);
            array_push(_keptMeshes, _meshes[_i]);
            array_push(_keptSources, _source);
        }
        else
        {
            if (_source.vertexBuffer != undefined && buffer_exists(_source.vertexBuffer))
            {
                buffer_delete(_source.vertexBuffer);
            }
            
            _meshes[_i].Destroy();
            
            if (!_empty[_i])
            {
                _dropped++;
            }
        }
        
        _i++;
    }
    
    if (_dropped > 0 || _removed > 0)
    {
        _model.__meshes = _keptMeshes;
        __data.meshes = _keptSources;
        
        _g = 0;
        repeat (array_length(_model.__gameModels))
        {
            var _entries = _model.__gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_entries))
            {
                _entries[_e].mesh = _map[_entries[_e].mesh];
                _e++;
            }
            
            _g++;
        }
    }
    
    if (_dropped > 0)
    {
        if (__file.lodCount > 0)
        {
            __BactaAlert($"{_dropped} mesh(es) that only lower LODs use have been removed");
        }
        else
        {
            __BactaAlert($"{_dropped} mesh(es) aren't used by any layer and have been removed.");
        }
    }
    
    var _materials = __BactaMeshEncodingMaterials(_model);
    __data.meshMaterials = _materials;
    
    _i = 0;
    repeat (array_length(_model.__meshes))
    {
        var _material = _model.__materials[_materials[_i]];
        var _source = __data.meshes[_i];
        var _layout = BactaVertexFormatGetLayout(_material.vertexFormat, _material.textureIndex != -1);
        
        if (_layout.stride != _source.geometry.vertexStride)
        {
            __BactaFail($"Material mismatch: Mesh {_i} has stride {_source.geometry.vertexStride} and material {_materials[_i]}'s has vertex format stride {_layout.stride}.");
        }
        
        _i++;
    }
}