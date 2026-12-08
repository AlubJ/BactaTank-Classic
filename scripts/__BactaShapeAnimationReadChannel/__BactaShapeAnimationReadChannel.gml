// Feather disable all

function __BactaShapeAnimationReadChannel(_buffer, _pointer, _base, _type, _intervalCount, _frameCount)
{
    buffer_seek(_buffer, buffer_seek_start, _pointer);
    
    var _masksPtr = buffer_read(_buffer, buffer_u32) - _base;
    var _offsetsPtr = buffer_read(_buffer, buffer_u32) - _base;
    var _dataPtr = buffer_read(_buffer, buffer_u32) - _base;
    
    var _masks = array_create(_intervalCount * 4, 0);
    var _keyCount = 0;
    
    buffer_seek(_buffer, buffer_seek_start, _masksPtr);
    
    var _m = 0;
    repeat (_intervalCount * 4)
    {
        _masks[_m] = buffer_read(_buffer, buffer_u8);
        _keyCount += __BactaBitCount(_masks[_m]);
        _m++;
    }
    
    var _offsets = array_create(_intervalCount, 0);
    
    buffer_seek(_buffer, buffer_seek_start, _offsetsPtr);
    
    var _o = 0;
    repeat (_intervalCount)
    {
        _offsets[_o] = buffer_read(_buffer, buffer_u16);
        _o++;
    }
    
    // Keys are 4 values each: time, inverse duration, value, rate
    var _keys = undefined;
    var _k = 0;
    
    buffer_seek(_buffer, buffer_seek_start, _dataPtr);
    
    if (_type == 2)
    {
        var _tangentScale = buffer_read(_buffer, buffer_f32);
        var _valueScale = buffer_read(_buffer, buffer_f32);
        
        _keys = array_create(_keyCount * 4, 0);
        
        repeat (_keyCount)
        {
            _keys[_k * 4 + 2] = buffer_read(_buffer, buffer_s16) * _valueScale;
            _keys[_k * 4 + 3] = buffer_read(_buffer, buffer_s8) * _tangentScale;
            _keys[_k * 4] = buffer_read(_buffer, buffer_u8);
            _k++;
        }
    }
    else
    {
        _keys = array_create((_keyCount + 1) * 4, 0);
        
        repeat ((_keyCount + 1) * 4)
        {
            _keys[_k] = buffer_read(_buffer, buffer_f32);
            _k++;
        }
    }
    
    var _length = array_length(_keys);
    var _values = array_create(_frameCount, 0);
    
    var _f = 0;
    repeat (_frameCount)
    {
        var _offset = __BactaShapeAnimationKeyIndex(_masks, _offsets, _intervalCount, _f) * 4;
        
        if (_type == 2)
        {
            if (_length == 0)
            {
                _values[_f] = 0;
            }
            else if (_offset >= _length - 4)
            {
                _values[_f] = _keys[_length - 2];
            }
            else
            {
                var _duration = _keys[_offset + 4] - _keys[_offset];
                
                if (_duration <= 0)
                {
                    _values[_f] = _keys[_offset + 2];
                }
                else
                {
                    _values[_f] = __BactaShapeAnimationHermite(_f, _keys[_offset], _keys[_offset + 4], 1 / _duration, _keys[_offset + 2], _keys[_offset + 6], _keys[_offset + 3], _keys[_offset + 7]);
                }
            }
        }
        else
        {
            if (_offset + 7 >= _length)
            {
                _values[_f] = (_offset + 2 < _length) ? _keys[_offset + 2] : 0;
            }
            else
            {
                _values[_f] = __BactaShapeAnimationHermite(max(_f, 1), _keys[_offset], _keys[_offset + 4], _keys[_offset + 1], _keys[_offset + 2], _keys[_offset + 6], _keys[_offset + 3], _keys[_offset + 7]);
            }
        }
        
        _f++;
    }
    
    return _values;
}