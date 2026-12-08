// Feather disable all

function __BactaShapeAnimationKeyIndex(_masks, _offsets, _intervalCount, _frame)
{
    var _position = max(1, _frame);
    var _interval = clamp((floor(_position) - 1) >> 5, 0, _intervalCount - 1);
    var _local = clamp(floor(_position - (_interval << 5) - 1), 0, 31);
    var _subinterval = _local >> 3;
    var _mask = (1 << ((_local & 0x7) + 1)) - 1;
    
    var _keyframe = 0;
    
    var _s = 0;
    repeat (_subinterval)
    {
        _keyframe += __BactaBitCount(_masks[_interval * 4 + _s]);
        _s++;
    }
    
    _keyframe += __BactaBitCount(_masks[_interval * 4 + _subinterval] & _mask);
    
    return max(0, _offsets[_interval] + _keyframe - 1);
}