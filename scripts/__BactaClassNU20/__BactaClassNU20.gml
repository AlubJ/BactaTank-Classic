// Feather disable all

function __BactaClassNU20() constructor
{
    static _system = __BactaSystem();
    
    __buffer = undefined;
    __error = "";
    __cursor = 0;
    
    __file = {
        order: undefined,
        type: undefined,
        version: 0,
        lodCount: 0,
        nu20Buffer: undefined,
        nu20Offset: 0,
        nu20Size: 0,
        gsnhOffset: 0,
        pntrOffset: 0,
        dataOffset: 0,
        dataSize: 0,
    }
    
    __registry = {
        root: undefined,
        objects: [  ],
        table: {  },
        pointerLocations: [  ],
        pointerTargets: [  ],
    };
    
    __data = {
        textures: [  ],
        textureSlotMap: [  ],
        meshes: [  ],
        meshMaterials: [  ],
    };
    
    __export = {
        model: undefined,
        blocks: {  },
        order: [  ],
        strings: undefined,
        slotOfTexture: [  ],
        textureSlots: [  ],
        materials: [  ],
        materialOrder: [  ],
        materialIndex: [  ],
        materialArray: undefined,
        skeleton: {  },
        meshOrder: [  ],
        geometries: [  ],
        geometryList: [  ],
        instances: [  ],
        items: [  ],
        layerSlots: [  ],
        displayScene: undefined,
        geomCalls: [  ],
        hspecials: [  ],
        clipBounds: undefined,
        specials: [  ],
        root: undefined,
        textureBytes: 0,
    };
    
    __encode = {
        vertexBuffers: [  ],
        indices: [  ],
        meshBuffers: [  ],
        buffers: [  ],
        meshMaterials: [  ],
    };
    
    __write = {
        buffer: undefined,
        pointers: [  ],
        data: undefined,
        nu20: undefined,
    };
    
    // Registry
    static __Register = __BactaNU20Register;
    static __RegisterFields = __BactaNU20RegisterFields;
    static __RegisterData = __BactaNU20RegisterData;
    static __GetObject = __BactaNU20GetObject;
    static __GetObjects = __BactaNU20GetObjects;
    static __FindObjectAt = __BactaNU20FindObjectAt;
    static __Ptr = __BactaNU20Ptr;
    static __IsGarbage = __BactaNU20IsGarbage;
    
    // Reading
    static __ReadFields = __BactaNU20ReadFields;
    static __ReadGap = __BactaNU20ReadGap;
    static __ParseStructArray = __BactaNU20ParseStructArray;
    static __ParsePointerArray = __BactaNU20ParsePointerArray;
    static __ReadPointerArray = __BactaNU20ReadPointerArray;
    static __ReadBytes = __BactaNU20ReadBytes;
    static __ReadString = __BactaNU20ReadString;
    static __ReadEncodedName = __BactaNU20ReadEncodedName;
    static __ReadS32Array = __BactaNU20ReadS32Array;
    static __ReadF32Array = __BactaNU20ReadF32Array;
    
    // Writing
    static __WritePointer = __BactaNU20WritePointer;
    static __WritePointerArray = __BactaNU20WritePointerArray;
    static __WriteBytes = __BactaNU20WriteBytes;
    static __WriteFields = __BactaNU20WriteFields;
    static __WritePointerTable = __BactaNU20WritePointerTable;
    
    // Supplementary
    static __GetRootSize = __BactaNU20GetRootSize;
    static __GetRenderStateSize = __BactaNU20GetRenderStateSize;
    static __GetMaterialUsedSize = __BactaNU20GetMaterialUsedSize;
    static __GetTextureFields = __BactaNU20GetTextureFields;
    static __GetTextureSize = __BactaNU20GetTextureSize;
    static __GetMaterialFields = __BactaNU20GetMaterialFields;
    static __GetMaterialSize = __BactaNU20GetMaterialSize;
    static __GetGeometryFields = __BactaNU20GetGeometryFields;
    static __GetGeometrySize = __BactaNU20GetGeometrySize;
    static __GetRootFields = __BactaNU20GetRootFields;
    static __GetIndexCount = __BactaNU20GetIndexCount;
    
    // Cleanup
    static __Destroy = __BactaNU20Destroy;
    
    // Importing, data section
    static __CopyDataRange = __BactaNU20CopyDataRange;
    static __ReadDataIndices = __BactaNU20ReadDataIndices;
    
    // Importing, to model
    static __GetTextureIndex = __BactaNU20GetTextureIndex;
    static __ToModelTextureRefs = __BactaNU20ToModelTextureRefs;
    static __CopyFields = __BactaNU20CopyFields;
    static __ReadSpecialName = __BactaNU20ReadSpecialName;
    
    // Importing, checks and logging
    static __CheckCoverage = __BactaNU20CheckCoverage;
    static __CheckLayers = __BactaNU20CheckLayers;
    static __CollectSlotGeometries = __BactaNU20CollectSlotGeometries;
    static __CollectHSpecialGeometries = __BactaNU20CollectHSpecialGeometries;
    static __LogSummary = __BactaNU20LogSummary;
    static __LogMaterials = __BactaNU20LogMaterials;
    static __LogNativeScene = __BactaNU20LogNativeScene;
    static __LogDisplayScene = __BactaNU20LogDisplayScene;
    static __LogBones = __BactaNU20LogBones;
    static __LogLocators = __BactaNU20LogLocators;
    static __LogLayers = __BactaNU20LogLayers;
    static __LogShadowGroups = __BactaNU20LogShadowGroups;
    static __LogScene = __BactaNU20LogScene;
    
    // Exporting, objects
    static __Ref = __BactaNU20Ref;
    static __DefineBlock = __BactaNU20DefineBlock;
    static __Emit = __BactaNU20Emit;
    static __EmitPointers = __BactaNU20EmitPointers;
    static __EmitData = __BactaNU20EmitData;
    static __EmitObject = __BactaNU20EmitObject;
    static __EmitItem = __BactaNU20EmitItem;
    static __TagToU32 = __BactaNU20TagToU32;
    static __StringOffset = __BactaNU20StringOffset;
    static __String = __BactaNU20String;
    
    // Exporting, from model
    static __FieldsFromEntity = __BactaNU20FieldsFromEntity;
    static __FromModelTextureRefs = __BactaNU20FromModelTextureRefs;
    static __DDSFourCC = __BactaNU20DDSFourCC;
    static __GetTextureFormatCode = __BactaNU20GetTextureFormatCode;
    static __AllBits = __BactaNU20AllBits;
    
    ///
    /// Run the steps
    ///
    static Run = function()
    {
        var _steps = GetSteps();
        
        var _i = 0;
        repeat (array_length(_steps))
        {
            var _result = undefined;
            
            do
            {
                _result = _steps[_i].run();
                
                if (is_bool(_result) && !_result)
                {
                    return undefined;
                }
            }
            until (!is_real(_result) || _result >= 1);
            
            _i++;
        }
        
        return true;
    }
    
    static GetError = function()
    {
        return __error;
    }
}