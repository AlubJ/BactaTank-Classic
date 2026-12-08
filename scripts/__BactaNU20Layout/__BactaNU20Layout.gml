// Feather disable all

/// @self BactaNU20
function __BactaNU20Layout()
{
    var _offset = BACTA_NU20_HEADER_SIZE;
    
    var _i = 0;
    repeat (array_length(__export.order))
    {
        var _block = __export.blocks[$ __export.order[_i]];
        _block.offset = _offset;
        
        var _cursor = _offset + (_block.untagged ? 0 : 8) + _block.headerSize;
        
        var _j = 0;
        repeat (array_length(_block.objects))
        {
            var _object = _block.objects[_j];
            var _align = _object.align;
            
            _cursor = ((_cursor + _align - 1) div _align) * _align;
            _object.offset = _cursor;
            _cursor += _object.size;
            
            _j++;
        }
        
        var _end = ((_cursor + 15) div 16) * 16;
        _block.size = max(_end - _offset, _block.untagged ? 0 : 0x10);
        _offset += _block.size;
        
        _i++;
    }
    
    return _offset;
}