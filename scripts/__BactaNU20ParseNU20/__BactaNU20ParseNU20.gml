// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseNU20()
{
    buffer_jump(__buffer, __file.nu20Offset + 4);
    
    __file.nu20Size = -buffer_read(__buffer, buffer_s32);
    __file.version = buffer_read(__buffer, buffer_u32);
    var _unknown0C = buffer_read(__buffer, buffer_s32);
    
    if (__file.nu20Size < BACTA_NU20_HEADER_SIZE || __file.nu20Offset + __file.nu20Size > buffer_get_size(__buffer))
    {
        __BactaFail($"NU20 size {__file.nu20Size} is invalid for a file of {buffer_get_size(__buffer)} bytes.");
    }
    
    __file.nu20Buffer = buffer_create(__file.nu20Size, buffer_fixed, 1);
    buffer_copy(__buffer, __file.nu20Offset, __file.nu20Size, __file.nu20Buffer, 0);
    
    if (__file.order == BACTA_NU20_ORDER_FIRST)
    {
        __file.dataOffset = __file.nu20Size;
        __file.dataSize = buffer_get_size(__buffer) - __file.nu20Size - 4;
    }
    else
    {
        __file.dataOffset = 0;
        __file.dataSize = __file.nu20Offset - 4;
    }
    
    buffer_jump(__buffer, 0);
    
    __Register("NU20", 0, 0x10, {
        version: __file.version,
        unknown0C: _unknown0C
    });
    
    LaunchLog($"[Import] NU20Size: {__file.nu20Size}");
    LaunchLog($"[Import] NU20Version: {__file.version}");
    LaunchLog($"[Import] DataOffset: {__file.dataOffset}");
    LaunchLog($"[Import] DataSize: {__file.dataSize}");
}