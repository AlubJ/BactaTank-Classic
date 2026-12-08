// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogSummary()
{
    var _order = (__file.order == BACTA_NU20_ORDER_FIRST) ? "NU20 first" : "data first";
    
    LaunchLog($"[Import] NU20 v{__file.version}, {_order}, nu20 size {__file.nu20Size}, data size {__file.dataSize}");
    LaunchLog($"[Import] {array_length(__registry.pointerLocations)} pointers, {array_length(__registry.objects)} objects");
    LaunchLog($"[Import] Root/GSNH at 0x{BactaToHex(__file.gsnhOffset + 8)}: {__registry.root.textureCount} textures, {__registry.root.materialCount} materials, {__registry.root.instanceCount} instances");
    
    __LogMaterials();
    __LogNativeScene();
    __LogDisplayScene();
    __LogBones();
    __LogLocators();
    __LogLayers();
    __LogShadowGroups();
}
