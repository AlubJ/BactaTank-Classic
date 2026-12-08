function AppBoneInspector() : AppInspector("Bone") constructor
{
    static __Get = function (_model, _index)
    {
        return _model.GetBone(_index);
    }
    
    static __Render = function (_model, _bone)
    {
        if (ImGuiBeginChild("BoneEditor", 0, -1, ImGuiChildFlags.Border))
        {
            __RenderGeneral(_model, _bone);
            __RenderBindPose(_model, _bone);
            __RenderOther(_bone);
        }
        
        ImGuiEndChild();
    }
    
    static __RenderGeneral = function (_model, _bone)
    {
        var _boneItems = AppListItems("bone");
        var _children = 0;
        var _locators = 0;
        
        var _i = 0;
        repeat (_model.GetBoneCount())
        {
            if (_model.GetBone(_i).parent == __index)
            {
                _children++;
            }
            
            _i++;
        }
        
        _i = 0;
        repeat (_model.GetLocatorCount())
        {
            if (_model.GetLocator(_i).bone == __index)
            {
                _locators++;
            }
            
            _i++;
        }
        
        UIGroupBegin("General");
        UIFormBegin(110);
        
        var _name = UIRowText("Name", _bone.name);
        
        if (UIChanged())
        {
            __edit.Apply("bone.set", [ __index ], { name: _name }, __SetValues);
        }
        
        UIRowValue("Parent", (_bone.parent >= 0 && _bone.parent < array_length(_boneItems)) ? _boneItems[_bone.parent] : "None");
        UIRowValue("Children", _children);
        UIRowValue("Locators", _locators);
        UIRowValue("Flags", $"0x{BactaToHex(_bone.flags)}");
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __RenderBindPose = function (_model, _bone)
    {
        var _local = BactaMatrixDecompose(_bone.bindMatrix);
        var _world = _model.GetBoneWorldMatrices()[__index];
        
        UIGroupBegin("Bind Pose");
        UIFormBegin(110);
        
        ImGuiBeginDisabled();
        UIRowVec("Position", _local.translation);
        UIRowVec("Rotation", _local.rotation);
        UIRowVec("Scale", _local.scale);
        UIRowVec("World Position", [ _world[12], _world[13], _world[14] ]);
        ImGuiEndDisabled();
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __RenderOther = function (_bone)
    {
        UIGroupBegin("Other");
        UIFormBegin(110);
        
        ImGuiBeginDisabled();
        UIRowVec("Locator Offset", _bone.locatorOffset);
        ImGuiEndDisabled();
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __SetValues = function (_model, _args, _values)
    {
        return _model.SetBoneValues(_args[0], _values);
    }
}