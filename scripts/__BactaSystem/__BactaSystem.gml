// Feather disable all
__BactaSystem();

function __BactaSystem()
{
    static _system = undefined;
    if (_system != undefined) return _system;
    
    _system = {  };
    with (_system)
    {
        __project = undefined;
        
        __model = undefined;
        __modelPath = "";
        __modelSerial = 0;
        __modelRevision = 0;
        __modelSavedRevision = 0;
        
        __modelExportPath = "";
        __modelExportVersion = BACTA_NU20_FORMAT_2;
        
        // Setup the fields (C++ struct to weird ass GameMaker struct)
        __nu20RootFieldsV4 = __BactaNU20RootFields();
        __nu20RootFieldsV2 = __BactaFieldsForVersion(__nu20RootFieldsV4, 2);
        __nu20MaterialFields = __BactaNU20MaterialFields();
        __nu20MaterialFieldsV1 = __BactaFieldsForVersion(__nu20MaterialFields, 1);
        __nu20NativeSceneFields = __BactaNU20NativeSceneFields();
        __nu20GeometryFieldsV1 = __BactaNU20GeometryFieldsV1();
        __nu20GeometryFields = __BactaNU20GeometryFieldsV2();
        __nu20DisplaySceneFields = __BactaNU20DisplaySceneFields();
        __nu20DisplayItemFields = __BactaNU20DisplayItemFields();
        __nu20ClipObjectFields = __BactaNU20ClipObjectFields();
        __nu20DisplaySpecialFields = __BactaNU20DisplaySpecialFields();
        __nu20DisplayListFields = __BactaNU20DisplayListFields();
        __nu20SortPriorityFields = __BactaNU20SortPriorityFields();
        __nu20MaterialAnimationFields = __BactaNU20MaterialAnimationFields();
        __nu20MatrixFields = __BactaNU20MatrixFields();
        __nu20BoneFields = __BactaNU20BoneFields();
        __nu20LocatorFields = __BactaNU20LocatorFields();
        __nu20LayerFields = __BactaNU20LayerFields();
        __nu20HSpecialFields = __BactaNU20HSpecialFields();
        __nu20ShadowGroupFields = __BactaNU20ShadowGroupFields();
        __nu20SplineFields = __BactaNU20SplineFields();
        __nu20SplineRecordFields = __BactaNU20SplineRecordFields();
        __nu20InstanceAnimationFields = __BactaNU20InstanceAnimationFields();
        __nu20AnimationFields = __BactaNU20AnimationFields();
        __nu20TextureAnimationFields = __BactaNU20TextureAnimationFields();
        __nu20PortalFields = __BactaNU20PortalFields();
        __nu20RoomFields = __BactaNU20RoomFields();
        __nu20AnimationEndFrameFields = __BactaNU20AnimationEndFrameFields();
        __nu20TextureFieldsV2 = __BactaNU20TextureFieldsV2();
        __nu20TextureFieldsV4 = __BactaNU20TextureFieldsV4();
        
        __nu20MaterialBits = __BactaNU20MaterialBits();
        
        __alerts = [  ];
        
        __BactaTrace($"Welcome to BactaTank Classic by Alun Jones. Version {BACTA_VERSION} {BACTA_DATE}");
    }
    
    return _system;
}