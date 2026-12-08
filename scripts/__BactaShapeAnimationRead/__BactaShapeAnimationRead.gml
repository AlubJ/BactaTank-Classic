// Feather disable all

///
/// from: https://github.com/2mt9/Tt-Games-Blend-Shape-Animation-Addon
///
function __BactaShapeAnimationRead(_buffer)
{
    if (buffer_get_size(_buffer) < 12)
    {
        __BactaFail("This file isn't a shape animation.");
    }
    
    buffer_seek(_buffer, buffer_seek_start, 0);
    
    var _version = buffer_read(_buffer, buffer_u32);
    
    if (_version != 2)
    {
        __BactaFail($"Unsupported shape animation version {_version}.");
    }
    
    var _base = buffer_read(_buffer, buffer_u32);
    
    buffer_seek(_buffer, buffer_seek_start, buffer_read(_buffer, buffer_u32) - _base);
    
    var _length = buffer_read(_buffer, buffer_f32);
    var _groupCount = buffer_read(_buffer, buffer_u16);
    var _channelsPerGroup = buffer_read(_buffer, buffer_u16);
    var _intervalCount = buffer_read(_buffer, buffer_u16);
    buffer_read(_buffer, buffer_u16); // unknown
    var _channelsPtr = buffer_read(_buffer, buffer_u32) - _base;
    var _typesPtr = buffer_read(_buffer, buffer_u32) - _base;
    var _flagsPtr = buffer_read(_buffer, buffer_u32) - _base;
    
    var _total = _groupCount * _channelsPerGroup;
    var _frameCount = max(1, round(_length));
    
    // Key types: 0 constant | 1 full | 2 compressed | 4 boolean
    var _types = array_create(_total, 0);
    
    buffer_seek(_buffer, buffer_seek_start, _typesPtr);
    
    var _i = 0;
    repeat (_total)
    {
        _types[_i] = buffer_read(_buffer, buffer_u8);
        _i++;
    }
    
    var _flags = array_create(_groupCount, 0);
    
    buffer_seek(_buffer, buffer_seek_start, _flagsPtr);
    
    _i = 0;
    repeat (_groupCount)
    {
        _flags[_i] = buffer_read(_buffer, buffer_u8);
        _i++;
    }
    
    // Each channel entry is a constant or a pointer to its keys
    var _entries = array_create(_total, 0);
    
    buffer_seek(_buffer, buffer_seek_start, _channelsPtr);
    
    _i = 0;
    repeat (_total)
    {
        _entries[_i] = (_types[_i] == 0) ? buffer_read(_buffer, buffer_f32) : buffer_read(_buffer, buffer_u32) - _base;
        _i++;
    }
    
    var _groups = array_create(_groupCount, undefined);
    var _unsupported = 0;
    
    var _g = 0;
    repeat (_groupCount)
    {
        var _channels = array_create(_channelsPerGroup, 0);
        
        var _c = 0;
        repeat (_channelsPerGroup)
        {
            var _index = _g * _channelsPerGroup + _c;
            var _type = _types[_index];
            
            if (_type == 0)
            {
                _channels[_c] = _entries[_index];
            }
            else if (_type == 1 || _type == 2)
            {
                _channels[_c] = __BactaShapeAnimationReadChannel(_buffer, _entries[_index], _base, _type, _intervalCount, _frameCount);
            }
            else
            {
                _unsupported++;
            }
            
            _c++;
        }
        
        _groups[_g] = _channels;
        _g++;
    }
    
    if (_unsupported > 0)
    {
        __BactaAlert($"{_unsupported} shape animation channel(s) have an unsupported key type.");
    }
    
    var _animation = new BactaShapeAnimation();
    _animation.frameCount = _frameCount;
    _animation.channelsPerGroup = _channelsPerGroup;
    _animation.groups = _groups;
    _animation.flags = _flags;
    
    buffer_seek(_buffer, buffer_seek_start, 0);
    
    return _animation;
}