// Feather disable all

/// @self BactaNU20
function __BactaNU20ToModel()
{
    var _model = new BactaModel();
    _model.__type = __file.type;
    _model.__version = __file.version;
    
    __ToModelTextures(_model);
    __ToModelMaterials(_model);
    __ToModelMeshes(_model);
    __ToModelSkeleton(_model);
    __ToModelLayers(_model);
    
    if (__file.type == BACTA_NU20_TYPE_GSC)
    {
        __BactaAlert($"Model type is a scene, and will load as view only.");
        __ToModelInstances(_model);
    }
    
    __ToModelMeshCheck(_model);
    __ToModelExtras(_model);
    
    _model.__GenerateNames();
    
    __data.textures = [  ];
    
    __BactaTrace($"[Convert] {_model.GetTextureCount()} textures, {_model.GetMaterialCount()} materials, {_model.GetMeshCount()} meshes, {_model.GetBoneCount()} bones, {_model.GetLocatorCount()} locators, {_model.GetLayerCount()} layers, {array_length(_model.__shadowGroups)} shadow groups");
    
    return _model;
}