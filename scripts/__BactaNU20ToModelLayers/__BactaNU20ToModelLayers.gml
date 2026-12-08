// Feather disable all

function __BactaNU20ToModelLayers(_model)
{
    var _layers = __GetObjects("layer");
    var _boneCount = max(__registry.root.boneCount, 0);
    
    var _i = 0;
    repeat (array_length(_layers))
    {
        var _layer = new BactaLayer();
        
        if (_layers[_i].name != 0)
        {
            _layer.SetFileName(__ReadString(_layers[_i].name));
        }
        else
        {
            _layer.prefixed = false;
            _layer.named = false;
        }
        
        array_push(_model.__layers, _layer);
        
        _i++;
    }
    
    _i = 0;
    repeat (array_length(_layers))
    {
        var _source = _layers[_i];
        
        __ToModelLayerSlot(_model, _i, _source.static, _boneCount, false, false);
        __ToModelLayerSlot(_model, _i, _source.staticBlend, _boneCount, false, true);
        __ToModelLayerSlot(_model, _i, _source.skinned, 0, true, false);
        __ToModelLayerSlot(_model, _i, _source.skinnedBlend, 0, true, true);
        
        _i++;
    }
}