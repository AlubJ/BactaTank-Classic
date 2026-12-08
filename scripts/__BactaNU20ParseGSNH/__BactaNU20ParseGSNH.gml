// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseGSNH()
{
    __registry.root = __RegisterFields("root", __file.gsnhOffset, __GetRootSize(), __GetRootFields());
    
    __ParsePointerArray("textureArray", __registry.root.textures, __registry.root.textureCount, __RegisterTexture);
    __ParsePointerArray("materialArray", __registry.root.materials, __registry.root.materialCount, __RegisterMaterial);
    
    __file.lodCount = 0;
    var _lod = __registry.root[$ "nextLod"] ?? 0;
    
    repeat (16)
    {
        if (_lod == 0 || __IsGarbage(_lod))
        {
            break;
        }
        
        __file.lodCount++;
        _lod = __RegisterFields("lodRoot", _lod, __GetRootSize(), __GetRootFields()).nextLod;
    }
    
    if (__file.lodCount > 0)
    {
        LaunchLog($"[Import] {__file.lodCount} extra LOD levels, only LOD 0 is imported");
    }
}