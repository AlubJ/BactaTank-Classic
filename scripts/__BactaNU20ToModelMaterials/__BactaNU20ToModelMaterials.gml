// Feather disable all

/// @self BactaNU20
function __BactaNU20ToModelMaterials(_model)
{
    var _scene = __GetObject(__registry.root.displayScene);
    var _lists = (_scene != undefined) ? (__GetObject(_scene.displayLists) ?? [  ]) : [  ];
    var _targets = __GetObject(__registry.root.materials) ?? [  ];
    
    var _i = 0;
    repeat (array_length(_targets))
    {
        var _source = __GetObject(_targets[_i]);
        var _material = new BactaMaterial();
        
        if (_source != undefined)
        {
            var _table = __GetMaterialFields();
            
            __CopyFields(_material, _source, _table);
            __ToModelTextureRefs(_material, _table);
            
            _material.vertexAttributes = BactaVertexFormatGetAttributes(_material.vertexFormat, _material.textureIndex != -1);
            
            if (__file.version < 2)
            {
                // Version 1 only has its shader defines in textureFlags
                _material.shaderFlags = _material.textureFlags;
            }
            else if (_material.textureFlags != _material.shaderFlags)
            {
                LaunchLog($"[Import] Material {_i} textureFlags 0x{BactaToHex(_material.textureFlags)} differs from shaderFlags 0x{BactaToHex(_material.shaderFlags)}");
            }
        }
        
        if (_i < array_length(_lists))
        {
            var _list = __GetObject(_lists[_i]);
            
            if (_list != undefined && _list.renderState != 0)
            {
                _material.displayRenderState = variable_clone(__GetObject(_list.renderState) ?? {  });
            }
        }
        
        array_push(_model.__materials, _material);
        
        _i++;
    }
    
    var _priorities = __GetObjects("sortPriority");
    
    _i = 0;
    repeat (array_length(_model.__materials))
    {
        var _material = _model.__materials[_i];
        
        _material.sortOverride = false;
        _material.sortOverride = (_material.GetSortPriority() != _material.sortPriority);
        
        _i++;
    }
}