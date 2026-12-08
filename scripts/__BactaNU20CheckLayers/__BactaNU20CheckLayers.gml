// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20CheckLayers()
{
    var _layers = __GetObjects("layer");
    var _blendCount = 0;
    var _invalidCount = 0;
    
    var _i = 0;
    repeat (array_length(_layers))
    {
        var _layer = _layers[_i];
        
        var _solid = [  ];
        __CollectSlotGeometries(_layer.static, true, _solid);
        __CollectSlotGeometries(_layer.skinned, false, _solid);
        
        var _blend = [  ];
        __CollectSlotGeometries(_layer.staticBlend, true, _blend);
        __CollectSlotGeometries(_layer.skinnedBlend, false, _blend);
        
        _blendCount += array_length(_blend);
        
        var _j = 0;
        repeat (array_length(_solid))
        {
            if (_solid[_j].dynamicBufferCount > 0)
            {
                _invalidCount++;
                LaunchLog($"[Import] Warning! Layer {_i} has geometry with dynamic buffers outside a blend slot");
            }
            
            _j++;
        }
        
        _i++;
    }
    
    LaunchLog($"[Import] Layer check: {_blendCount} blend geometry references, {_invalidCount} invalid");
}
