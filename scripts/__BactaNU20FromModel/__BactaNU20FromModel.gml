// Feather disable all

/// @self BactaNU20
function __BactaNU20FromModel(_model)
{
    __export.model = _model;
    __file.version = self[$ "__version"] ?? _model.__version;
    __file.type = _model.__type;
    
    __BuildCharacterBlocks();
    
    __export.strings = {
        object: __EmitData("NTBL", "strings", [  ], buffer_u8, 1),
        offsets: {  }
    };
    
    __EmitTextures(_model);
    __EmitMaterials(_model);
    __EmitSkeleton(_model);
    __EmitDisplayScene(_model);
    __EmitMeshes(_model);
    __EmitDisplayTail(_model);
    __EmitRoot(_model);
    __LinkDisplayScene(_model);
    
    var _strings = __export.strings.object;
    __StringOffset("default_string");
    __StringOffset("");
    
    _strings.size = array_length(_strings.fields);
    __export.blocks[$ "NTBL"].header = [[buffer_u32, _strings.size]];
    
    return self;
}