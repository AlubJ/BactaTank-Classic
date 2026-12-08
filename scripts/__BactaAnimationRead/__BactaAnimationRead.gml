// Feather disable all

///
/// From: https://github.com/2mt9/Tt-Games-Animation-Addon
///
function __BactaAnimationRead(_buffer)
{
    if (buffer_get_size(_buffer) < 0x38)
    {
        __BactaFail("This file isn't an animation.");
    }
    
    buffer_seek(_buffer, buffer_seek_start, 0);
    
    var _version = "";
    repeat (4)
    {
        _version += chr(buffer_read(_buffer, buffer_u8));
    }
    
    if (_version != "4INA" && _version != "6INA" && _version != "8INA")
    {
        __BactaFail($"Unsupported animation version \"{_version}\".");
    }
    
    var _nodeCount = buffer_read(_buffer, buffer_u16);
    var _frameCount = buffer_read(_buffer, buffer_u16);
    var _groupSize = buffer_read(_buffer, buffer_u16);
    var _playbackFrameCount = buffer_read(_buffer, buffer_u16);
    
    buffer_seek(_buffer, buffer_seek_start, 0x1C);
    
    var _constantBase = buffer_read(_buffer, buffer_f32);
    var _constantScale = buffer_read(_buffer, buffer_f32);
    var _scalesPtr = buffer_read(_buffer, buffer_u32);
    var _constantsPtr = buffer_read(_buffer, buffer_u32);
    var _typesPtr = buffer_read(_buffer, buffer_u32);
    var _keysPtr = buffer_read(_buffer, buffer_u32);
    var _flagsPtr = buffer_read(_buffer, buffer_u32);
    
    // Constants
    var _constants = [  ];
    
    if (_constantsPtr != 0)
    {
        buffer_seek(_buffer, buffer_seek_start, _constantsPtr);
        
        repeat ((_typesPtr - _constantsPtr) div 2)
        {
            array_push(_constants, buffer_read(_buffer, buffer_u16) * _constantScale + _constantBase);
        }
    }
    
    // Flags
    var _flags = array_create(_nodeCount, 0);
    
    buffer_seek(_buffer, buffer_seek_start, _flagsPtr);
    
    var _i = 0;
    repeat (_nodeCount)
    {
        _flags[_i] = buffer_read(_buffer, buffer_u8);
        _i++;
    }
    
    // Key types: translate xyz, rotate xyz, scale xyz
    var _nodes = array_create(_nodeCount, undefined);
    var _curves = [  ];
    var _groupOffset = 0;
    var _unknown = 0;
    
    buffer_seek(_buffer, buffer_seek_start, _typesPtr);
    
    _i = 0;
    repeat (_nodeCount)
    {
        var _channels = array_create(9, 0);
        
        var _c = 0;
        repeat (9)
        {
            var _type = buffer_read(_buffer, buffer_u16);
            
            if (_type == 6 || _type == 7)
            {
                array_push(_curves, { node: _i, channel: _c, type: _type, offset: _groupOffset, scale: 1, minimum: 0 });
                _groupOffset += (_type == 6) ? 4 : 8;
            }
            else if (_type >= 0x10 && _type - 0x10 < array_length(_constants))
            {
                _channels[_c] = _constants[_type - 0x10];
            }
            else
            {
                _channels[_c] = (_c >= 6) ? 1 : 0;
                _unknown++;
            }
            
            _c++;
        }
        
        _nodes[_i] = { flags: _flags[_i], channels: _channels };
        _i++;
    }
    
    if (_unknown > 0)
    {
        __BactaAlert($"{_unknown} animation channel(s) have an unknown key type.");
    }
    
    // Curve scales and minimums
    buffer_seek(_buffer, buffer_seek_start, _scalesPtr);
    
    _i = 0;
    repeat (array_length(_curves))
    {
        _curves[_i].scale = buffer_read(_buffer, buffer_f32);
        _curves[_i].minimum = buffer_read(_buffer, buffer_f32);
        _i++;
    }
    
    // Curves
    var _blockCount = 0;
    
    if (array_length(_curves) > 0 && _groupSize > 0)
    {
        _blockCount = (_flagsPtr - _keysPtr) div _groupSize;
    }
    
    _i = 0;
    repeat (array_length(_curves))
    {
        var _curve = _curves[_i];
        _nodes[_curve.node].channels[_curve.channel] = __BactaAnimationReadCurve(_buffer, _keysPtr, _groupSize, _blockCount, _curve);
        _i++;
    }
    
    var _animation = new BactaAnimation();
    _animation.version = _version;
    _animation.frameCount = _frameCount;
    _animation.playbackFrameCount = _playbackFrameCount;
    _animation.nodes = _nodes;
    
    buffer_seek(_buffer, buffer_seek_start, 0);
    
    return _animation;
}