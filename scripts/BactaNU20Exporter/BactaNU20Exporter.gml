// Feather disable all

function BactaNU20Exporter(_model, _version) : __BactaClassNU20() constructor
{
    __model = _model;
    __version = _version;
    __output = undefined;
    __outputReturned = false;
    
    static GetSteps = function()
    {
        return [
            { label: "Encoding vertices",    run: method(self, __StepEncodeVertices) },
            { label: "Building structures",  run: method(self, __StepFromModel) },
            { label: "Writing data section", run: method(self, __StepWriteData) },
            { label: "Writing NU20",         run: method(self, __StepWriteNU20) },
            { label: "Writing file",         run: method(self, __StepWriteFile) },
        ];
    }
    
    static GetBuffer = function()
    {
        __outputReturned = true;
        return __output;
    }
    
    static Destroy = function()
    {
        __Destroy();
        
        if (!__outputReturned && __output != undefined && buffer_exists(__output))
        {
            buffer_delete(__output);
        }
        
        __output = undefined;
    }
    
    // gamemaker scoping is super weird but helpful for condensing constructor scripts
    // Asynchronous steps
    static __StepEncodeVertices = __BactaNU20ExporterStepEncodeVertices;
    static __StepFromModel = __BactaNU20ExporterStepFromModel;
    static __StepWriteData = __BactaNU20ExporterStepWriteData;
    static __StepWriteNU20 = __BactaNU20ExporterStepWriteNU20;
    static __StepWriteFile = __BactaNU20ExporterStepWriteFile;
    
    // From Model
    static __FromModel = __BactaNU20FromModel;
    static __BuildCharacterBlocks = __BactaNU20BuildCharacterBlocks;
    static __BuildInstances = __BactaNU20BuildInstances;
    static __EmitTextures = __BactaNU20EmitTextures;
    static __EmitMaterials = __BactaNU20EmitMaterials;
    static __EmitSkeleton = __BactaNU20EmitSkeleton;
    static __EmitDisplayScene = __BactaNU20EmitDisplayScene;
    static __EmitMeshes = __BactaNU20EmitMeshes;
    static __EmitDisplayTail = __BactaNU20EmitDisplayTail;
    static __EmitRoot = __BactaNU20EmitRoot;
    static __LinkDisplayScene = __BactaNU20LinkDisplayScene;
    
    // Write
    static __Layout = __BactaNU20Layout;
    static __WriteData = __BactaNU20WriteData;
    static __WriteNU20 = __BactaNU20WriteNU20;
    static __WriteObject = __BactaNU20WriteObject;
    static __WriteContainer = __BactaNU20WriteContainer;
}