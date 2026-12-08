// Feather disable all

function BactaNU20Importer(_buffer) : __BactaClassNU20() constructor
{
    __buffer = _buffer;
    __model = undefined;
    __modelReturned = false;
    __vertexMismatches = 0;
    
    static GetSteps = function()
    {
        var _steps = [
            { label: "Reading header",       run: method(self, __StepHeader) },
            { label: "Reading pointers",     run: method(self, __StepPointers) },
            { label: "Reading structures",   run: method(self, __StepStructures) },
            { label: "Reading data section", run: method(self, __StepDataSection) },
            { label: "Building model",       run: method(self, __StepToModel) },
            { label: "Decoding vertices",    run: method(self, __StepDecodeVertices) },
        ];
        
        if (BACTA_RUNNING_FROM_IDE)
        {
            array_push(_steps, { label: "Checking", run: method(self, __StepCheck) });
        }
        
        return _steps;
    }
    
    static GetModel = function()
    {
        __modelReturned = true;
        return __model;
    }
    
    static GetModelInProgress = function()
    {
        return __model;
    }
    
    static Destroy = function()
    {
        __Destroy();
        
        if (!__modelReturned && __model != undefined)
        {
            __model.Destroy();
        }
        
        __model = undefined;
    }
    
    // gamemaker scoping is super weird but helpful for condensing constructor scripts
    // Asynchronous steps
    static __StepHeader = __BactaNU20ImporterStepHeader;
    static __StepPointers = __BactaNU20ImporterStepPointers;
    static __StepStructures = __BactaNU20ImporterStepStructures;
    static __StepDataSection = __BactaNU20ImporterStepDataSection;
    static __StepToModel = __BactaNU20ImporterStepToModel;
    static __StepDecodeVertices = __BactaNU20ImporterStepDecodeVertices;
    static __StepCheck = __BactaNU20ImporterStepCheck;
    
    // NU20
    static __GetOrder = __BactaNU20GetOrder;
    static __GetType = __BactaNU20GetType;
    static __ParseNU20 = __BactaNU20ParseNU20;
    static __ParseHEAD = __BactaNU20ParseHEAD;
    static __ParsePNTR = __BactaNU20ParsePNTR;
    static __ParseGSNH = __BactaNU20ParseGSNH;
    static __ParseCharacter = __BactaNU20ParseCharacter;
    static __ParseHSpecialArray = __BactaNU20ParseHSpecialArray;
    static __ParseNativeScene = __BactaNU20ParseNativeScene;
    static __ParseDisplayScene = __BactaNU20ParseDisplayScene;
    static __ParseMaterialAnimations = __BactaNU20ParseMaterialAnimations;
    static __ParseHSpecialPool = __BactaNU20ParseHSpecialPool;
    static __ParseShadowGroups = __BactaNU20ParseShadowGroups;
    static __ParseScene = __BactaNU20ParseScene;
    static __ParseSplines = __BactaNU20ParseSplines;
    static __ParseInstanceAnimations = __BactaNU20ParseInstanceAnimations;
    static __ParseAnimations = __BactaNU20ParseAnimations;
    static __ParseTextureAnimations = __BactaNU20ParseTextureAnimations;
    static __ParsePortals = __BactaNU20ParsePortals;
    static __ParseAnimationEndFrames = __BactaNU20ParseAnimationEndFrames;
    
    static __RegisterTexture = __BactaNU20RegisterTexture;
    static __RegisterMaterial = __BactaNU20RegisterMaterial;
    static __RegisterGeometry = __BactaNU20RegisterGeometry;
    static __RegisterFaceOn = __BactaNU20RegisterFaceOn;
    static __RegisterDisplayList = __BactaNU20RegisterDisplayList;
    static __RegisterHeadItem = __BactaNU20RegisterHeadItem;
    static __RegisterLodList = __BactaNU20RegisterLodList;
    static __RegisterHSpecial = __BactaNU20RegisterHSpecial;
    static __RegisterAnimation = __BactaNU20RegisterAnimation;
    
    // Data
    static __ReadDataSection = __BactaNU20ReadDataSection;
    static __ReadDataTextures = __BactaNU20ReadDataTextures;
    static __ReadDataBuffers = __BactaNU20ReadDataBuffers;
    static __ReadMeshBuffers = __BactaNU20ReadMeshBuffers;
    static __ReadMeshDynamicBuffers = __BactaNU20ReadMeshDynamicBuffers;
    
    // To Model
    static ToModel = __BactaNU20ToModel;
    static __ToModelTextures = __BactaNU20ToModelTextures;
    static __ToModelMaterials = __BactaNU20ToModelMaterials;
    static __ToModelMeshes = __BactaNU20ToModelMeshes;
    static __ToModelLayerSlot = __BactaNU20ToModelLayerSlot;
    static __ToModelHSpecial = __BactaNU20ToModelHSpecial;
    static __ToModelSkeleton = __BactaNU20ToModelSkeleton;
    static __ToModelExtras = __BactaNU20ToModelExtras;
    static __ToModelLayers = __BactaNU20ToModelLayers;
    static __ToModelMeshCheck = __BactaNU20ToModelMeshCheck;
    static __ToModelInstances = __BactaNU20ToModelInstances;
}