// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseHEAD()
{
    buffer_jump(__file.nu20Buffer, 0x18);
    
    __file.pntrOffset = buffer_read_pointer(__file.nu20Buffer);
    __file.gsnhOffset = buffer_read_pointer(__file.nu20Buffer);
    
    buffer_jump(__file.nu20Buffer, 0);
    
    __Register("HEAD", 0x10, 0x10, {
        pntrOffset: __file.pntrOffset,
        gsnhOffset: __file.gsnhOffset
    });
    
    LaunchLog($"[Import] PNTROffset: {__file.pntrOffset}");
    LaunchLog($"[Import] GSNHOffset: {__file.gsnhOffset}");
}