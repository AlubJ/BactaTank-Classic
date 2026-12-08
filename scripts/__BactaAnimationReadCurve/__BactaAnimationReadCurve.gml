// Feather disable all

function __BactaAnimationReadCurve(_buffer, _keysPtr, _groupSize, _blockCount, _curve)
{
    var _count = max(0, _blockCount - 1);
    var _values = array_create(_count * 4, 0);
    var _weights = array_create(4, 0);
    var _start = 0;
    var _end = 0;
    var _w = 0;
    
    var _b = 0;
    repeat (_count)
    {
        var _address = _keysPtr + _b * _groupSize + _curve.offset;
        
        buffer_seek(_buffer, buffer_seek_start, _address);
        
        if (_curve.type == 6)
        {
            var _packed = buffer_read(_buffer, buffer_u32);
            var _control = _packed >> 8;
            
            buffer_seek(_buffer, buffer_seek_start, _address + _groupSize);
            
            _start = _packed & 0xFF;
            _end = buffer_read(_buffer, buffer_u32) & 0xFF;
            
            _w = 0;
            repeat (4)
            {
                _weights[_w] = ((_control >> (_w * 6)) & 0x3F) / 63;
                _w++;
            }
        }
        else
        {
            _start = buffer_read(_buffer, buffer_u16);
            
            var _a1 = buffer_read(_buffer, buffer_u16);
            var _a2 = buffer_read(_buffer, buffer_u16);
            var _a3 = buffer_read(_buffer, buffer_u16);
            
            buffer_seek(_buffer, buffer_seek_start, _address + _groupSize);
            
            _end = buffer_read(_buffer, buffer_u16);
            
            _weights[0] = (_a1 & 0x0FFF) / 4095;
            _weights[1] = (_a2 & 0x0FFF) / 4095;
            _weights[2] = (_a3 & 0x0FFF) / 4095;
            _weights[3] = ((_a1 >> 12) | ((_a2 & 0xF000) >> 8) | ((_a3 & 0xF000) >> 4)) / 4095;
        }
        
        _w = 0;
        repeat (4)
        {
            _values[_b * 4 + _w] = (_start + (_end - _start) * _weights[_w]) * _curve.scale + _curve.minimum;
            _w++;
        }
        
        _b++;
    }
    
    return _values;
}