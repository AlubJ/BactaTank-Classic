// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseHSpecialPool(_boneCount, _layerCount)
{
    var _usedCount = 0;
    var _lastUsed = 0;
    
    var _i = 0;
    repeat (array_length(__registry.objects))
    {
        var _object = __registry.objects[_i];
        
        if (_object.type == "hspecial")
        {
            _usedCount++;
            _lastUsed = max(_lastUsed, _object.offset);
        }
        
        _i++;
    }
    
    var _poolCount = (_boneCount + 1) * _layerCount * 2 - _usedCount;
    
    if (_usedCount == 0 || _poolCount <= 0)
    {
        return;
    }
    
    var _poolOffset = _lastUsed + 0x0C;
    
    __Register("hspecialPool", _poolOffset, _poolCount * 0x0C, {
        count: _poolCount,
        garbageTarget: __Ptr(_poolOffset)
    });
}