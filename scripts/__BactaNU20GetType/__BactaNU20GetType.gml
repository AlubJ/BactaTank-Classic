// Feather disable all

/// @self BactaNU20
function __BactaNU20GetType()
{
    buffer_jump(__file.nu20Buffer, __file.gsnhOffset + 0x168);
    var _boneCount = buffer_read(__file.nu20Buffer, buffer_s32);
    buffer_jump(__file.nu20Buffer, 0);
    
    return (_boneCount > 0) ? BACTA_NU20_TYPE_GHG : BACTA_NU20_TYPE_GSC;
}