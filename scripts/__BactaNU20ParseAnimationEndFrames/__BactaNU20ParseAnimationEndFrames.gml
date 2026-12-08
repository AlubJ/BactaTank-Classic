// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseAnimationEndFrames()
{
    var _entries = __ParseStructArray("animationEndFrame", __registry.root.animationEndFrames, __registry.root.animationEndFrameCount, 0x0C, _system.__nu20AnimationEndFrameFields);
    
    if (array_length(_entries) == 0)
    {
        return;
    }
    
    var _total = 0;
    
    var _i = 0;
    repeat (array_length(_entries))
    {
        _total += _entries[_i].keyCount;
        _i++;
    }
    
    __RegisterData("animationEndFrameTimes", _entries[0].times, _total * 4);
    __RegisterData("animationEndFrameValues", _entries[0].values, _total);
}