// Feather disable all

/// @self BactaNU20
function __BactaNU20WriteNU20(_root, _unknown0C)
{
    var _pntrBlock = __Layout();
    
    __write.buffer = buffer_create(_pntrBlock, buffer_grow, 1);
    buffer_fill(__write.buffer, 0, buffer_u8, 0, _pntrBlock);
    __write.pointers = [  ];
    
    var _i = 0;
    repeat (array_length(__export.order))
    {
        var _block = __export.blocks[$ __export.order[_i]];
        var _payload = _block.offset + (_block.untagged ? 0 : 8);
        
        if (_block.filler != 0)
        {
            buffer_fill(__write.buffer, _payload, buffer_u8, _block.filler, _block.offset + _block.size - _payload);
        }
        
        if (!_block.untagged)
        {
            buffer_jump(__write.buffer, _block.offset);
            buffer_write(__write.buffer, buffer_u32, __TagToU32(_block.tag));
            buffer_write(__write.buffer, buffer_s32, _block.size);
            
            if (_block.header != undefined)
            {
                var _j = 0;
                repeat (array_length(_block.header))
                {
                    buffer_write(__write.buffer, _block.header[_j][0], _block.header[_j][1]);
                    _j++;
                }
            }
            
            buffer_jump(__write.buffer, 0);
        }
        
        _i++;
    }
    
    // Objects
    _i = 0;
    repeat (array_length(__export.order))
    {
        var _block = __export.blocks[$ __export.order[_i]];
        
        var _j = 0;
        repeat (array_length(_block.objects))
        {
            __WriteObject(_block.objects[_j]);
            _j++;
        }
        
        _i++;
    }
    
    // HEAD, the GSNH pointer is tracked
    buffer_jump(__write.buffer, 0x10);
    buffer_write(__write.buffer, buffer_u32, BACTA_NU20_TAG_HEAD);
    buffer_write(__write.buffer, buffer_s32, 0x10);
    buffer_write(__write.buffer, buffer_s32, (_pntrBlock + 8) - 0x18);
    buffer_jump(__write.buffer, 0);
    
    __WritePointer(0x1C, __Ref(_root));
    
    // PNTR
    var _count = array_length(__write.pointers);
    var _pntrSize = ((8 + 4 + _count * 4 + 15) div 16) * 16;
    
    buffer_jump(__write.buffer, _pntrBlock);
    buffer_write(__write.buffer, buffer_u32, __TagToU32("PNTR"));
    buffer_write(__write.buffer, buffer_s32, _pntrSize);
    buffer_jump(__write.buffer, 0);
    
    __WritePointerTable(_pntrBlock + 8, __write.pointers);
    
    var _size = _pntrBlock + _pntrSize;
    buffer_resize(__write.buffer, _size);
    
    // NU20 header last
    buffer_jump(__write.buffer, 0);
    buffer_write(__write.buffer, buffer_u32, BACTA_NU20_IDENT);
    buffer_write(__write.buffer, buffer_s32, -_size);
    buffer_write(__write.buffer, buffer_u32, __file.version);
    buffer_write(__write.buffer, buffer_s32, _unknown0C);
    buffer_jump(__write.buffer, 0);
    
    var _out = __write.buffer;
    __write.buffer = undefined;
    
    LaunchLog($"[Export] NU20: {_size} bytes, {_count} pointers, {array_length(__export.order)} blocks");
    
    return _out;
}