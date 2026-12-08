// Feather disable all

function BactaArmatureDeserialize(_data)
{
    static _system = __BactaSystem();
    
    __BactaJsonCheckHeader(_data, BACTA_ARMATURE_MAGIC, BACTA_ARMATURE_VERSION, "skeleton");
    
    var _source = _data[$ "bones"];
    
    if (!is_array(_source) || array_length(_source) == 0)
    {
        __BactaFail("This armature has no bones.");
    }
    
    if (array_length(_source) > BACTA_BONE_LIMIT)
    {
        __BactaFail($"This armature has {array_length(_source)} bones which exceeds the limit {BACTA_BONE_LIMIT}.");
    }
    
    var _bones = [  ];
    
    var _i = 0;
    repeat (array_length(_source))
    {
        var _entry = _source[_i];
        
        if (!is_struct(_entry))
        {
            __BactaFail($"Bone {_i} is damaged.");
        }
        
        var _bone = new BactaBone();
        __BactaFieldsDeserialize(_bone, _entry[$ "fields"], _system.__nu20BoneFields, $"Bone {_i}");
        
        var _name = _entry[$ "name"] ?? "";
        
        if (!is_string(_name))
        {
            _name = "";
        }
        
        _bone.name = _name;
        _bone.bindMatrix = __BactaReadValues(_entry[$ "bindMatrix"], 16, $"Bone {_i}'s bind matrix");
        _bone.inverseBindMatrix = __BactaReadValues(_entry[$ "inverseBindMatrix"], 16, $"Bone {_i}'s inverse bind matrix");
        
        if (_bone.parent < -1 || _bone.parent >= _i)
        {
            __BactaFail($"Bone {_i} ({_name}) has parent {_bone.parent} a parent needs to be defined before their children.");
        }
        
        array_push(_bones, _bone);
        _i++;
    }
    
    return {
        bones: _bones,
        overrideBones: __BactaReadValues(_data[$ "overrideBones"] ?? [  ], -1, "Override bone map"),
    };
}