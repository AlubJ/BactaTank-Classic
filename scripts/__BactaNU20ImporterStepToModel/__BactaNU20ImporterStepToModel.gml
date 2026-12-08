// Feather disable all

function __BactaNU20ImporterStepToModel()
{
    try
    {
        __model = new BactaModel();
        __model.__type = __file.type;
        __model.__version = __file.version;
        
        __ToModelTextures(__model);
        __ToModelMaterials(__model);
        __ToModelMeshes(__model);
        __ToModelSkeleton(__model);
        __ToModelLayers(__model);
        
        if (__file.type == BACTA_NU20_TYPE_GSC)
        {
            __ToModelInstances(__model);
        }
        
        __ToModelMeshCheck(__model);
        __ToModelExtras(__model);
        
        __model.__GenerateNames();
        
        __data.textures = [  ];
        
        __BactaTrace($"[Convert] {__model.GetTextureCount()} textures, {__model.GetMaterialCount()} materials, {__model.GetMeshCount()} meshes, {__model.GetBoneCount()} bones, {__model.GetLocatorCount()} locators, {__model.GetLayerCount()} layers, {array_length(__model.__shadowGroups)} shadow groups");
        
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}