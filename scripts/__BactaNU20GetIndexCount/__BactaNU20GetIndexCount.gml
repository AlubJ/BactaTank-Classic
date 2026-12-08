// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20GetIndexCount(_geometry)
{
    if (_geometry.primitiveType == 0 || _geometry.triangleCount <= 0)
    {
        return 0;
    }
    
    if (_geometry.primitiveType == 6)
    {
        return _geometry.triangleCount + 2;
    }
    
    __BactaAlert($"Unknown primitive type {_geometry.primitiveType}.");
    return _geometry.triangleCount + 2;
}
