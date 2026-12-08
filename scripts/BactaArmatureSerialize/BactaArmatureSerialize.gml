// Feather disable all

function BactaArmatureSerialize(_model)
{
    static _system = __BactaSystem();
    
    var _bones = [  ];
    
    var _i = 0;
    repeat (_model.GetBoneCount())
    {
        var _bone = _model.GetBone(_i);
        
        array_push(_bones, {
            name: _bone.name,
            fields: __BactaFieldsSerialize(_bone, _system.__nu20BoneFields),
            bindMatrix: variable_clone(_bone.bindMatrix),
            inverseBindMatrix: variable_clone(_bone.inverseBindMatrix),
        });
        
        _i++;
    }
    
    return {
        magic: BACTA_ARMATURE_MAGIC,
        version: BACTA_ARMATURE_VERSION,
        bones: _bones,
        overrideBones: variable_clone(_model.GetArmature().overrideBones),
    };
}