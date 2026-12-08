// Feather disable all

/// @self BactaNU20
function __BactaNU20EmitMaterials(_model)
{
    var _materials = _model.__materials;
    var _table = __GetMaterialFields();
    var _count = array_length(_materials);
    
    __export.materialOrder = array_create(_count, 0);
    __export.materialIndex = array_create(_count, 0);
    __export.materials = [  ];
    
    var _i = 0;
    repeat (_count)
    {
        __export.materialOrder[_i] = _i;
        _i++;
    }
    
    array_sort(__export.materialOrder, method({ materials: _materials }, function(_a, _b)
    {
        var _keyA = max(materials[_a].GetSortPriority(), 1) - 1;
        var _keyB = max(materials[_b].GetSortPriority(), 1) - 1;
        
        return (_keyA != _keyB) ? _keyA - _keyB : _a - _b;
    }));
    
    _i = 0;
    repeat (_count)
    {
        var _source = __export.materialOrder[_i];
        var _fields = __FieldsFromEntity(_materials[_source], _table);
        _fields.vertexFormat = _materials[_source].GetVertexFormat();
        
        // Version 1 stores its shader defines in textureFlags
        if (__file.version < 2)
        {
            _fields.textureFlags = _materials[_source].shaderFlags;
        }
        
        _fields.sortPriority = _materials[_source].GetSortPriority();
        __FromModelTextureRefs(_fields, _table);
        __export.materialIndex[_source] = _i;
        
        array_push(__export.materials, __Emit("MS00", "material", __GetMaterialSize(), _table, _fields));
        _i++;
    }
    
    __export.blocks[$ "MS00"].header = [[buffer_u32, array_length(_materials)], [buffer_u32, 0]];
}