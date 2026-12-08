// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20GetMaterialUsedSize(_materialCount)
{
    return ((((_materialCount + 7) >> 3) + 15) >> 4) << 4;
}
