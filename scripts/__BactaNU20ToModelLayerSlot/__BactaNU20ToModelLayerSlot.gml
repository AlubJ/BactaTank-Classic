// Feather disable all

function __BactaNU20ToModelLayerSlot(_model, _layerIndex, _offset, _boneCount, _skinned, _blend)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    if (_boneCount <= 0)
    {
        __ToModelHSpecial(_model, _layerIndex, -1, _offset, _skinned, _blend);
        return;
    }
    
    var _targets = __GetObject(_offset) ?? [  ];
    
    var _i = 0;
    repeat (array_length(_targets))
    {
        var _target = _targets[_i];
        
        if (_target != undefined && _target != 0 && !__IsGarbage(_target))
        {
            __ToModelHSpecial(_model, _layerIndex, _i, _target, _skinned, _blend);
        }
        
        _i++;
    }
}