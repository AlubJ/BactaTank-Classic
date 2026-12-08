// Feather disable all

/// @self BactaNU20
function __BactaNU20ReadMeshBuffers(_vertexBuffers, _indexBuffers)
{
    __data.meshes = [  ];
    
    var _scene = __GetObject(__registry.root.nativeScene);
    
    if (_scene == undefined)
    {
        return;
    }
    
    var _targets = __GetObject(_scene.geometries) ?? [  ];
    
    var _i = 0;
    repeat (array_length(_targets))
    {
        var _geometry = __GetObject(_targets[_i]);
        
        if (_geometry != undefined)
        {
            var _stride = _geometry.vertexStride;
            
            array_push(__data.meshes, {
                offset: _targets[_i],
                geometry: _geometry,
                vertexBuffer: __CopyDataRange(_vertexBuffers, _geometry.vertexBuffer, _geometry.vertexOffset * _stride, _geometry.vertexCount * _stride),
                indices: __ReadDataIndices(_indexBuffers, _geometry.indexBuffer, _geometry.indexOffset, __GetIndexCount(_geometry)),
                dynamicBuffers: __ReadMeshDynamicBuffers(_geometry)
            });
        }
        
        _i++;
    }
}