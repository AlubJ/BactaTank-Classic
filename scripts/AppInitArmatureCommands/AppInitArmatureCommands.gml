function AppInitArmatureCommands()
{
    static _options = { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false };
    
    CmdrCommandAdd("bone.set", function (_index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _bone = _model.GetBone(_index);
        
        if (_bone == undefined)
        {
            return undefined;
        }
        
        return AppMementoSet(_bone, method({ model: _model, index: _index }, function (_values)
        {
            return model.SetBoneValues(index, _values);
        }), _values, _old, $"model:bone:{_index}");
    }, _options);
    
    CmdrCommandAdd("armature.export", function ()
    {
        var _model = BactaModelGet();
        
        if (_model.GetBoneCount() == 0)
        {
            UIMessage("Couldn't export armature", "This model has no bones.");
            return undefined;
        }
        
        var _path = StashDialogSave("Export Armature", [ "barm" ], "armature.barm");
        
        if (_path != "")
        {
            BactaArmatureSave(_model, _path);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("armature.import", function (_path = undefined)
    {
        _path ??= StashDialogOpen("Replace Armature", [ "barm" ]);
        
        if (_path == "")
        {
            return undefined;
        }
        
        var _armature = undefined;
        
        try
        {
            _armature = BactaArmatureLoad(_path);
        }
        catch (_e)
        {
            UIMessage("Couldn't load armature", _e.message);
            return undefined;
        }
        
        var _needed = BactaModelGet().GetBoneRefCount();
        var _count = array_length(_armature.bones);
        
        if (_count < _needed)
        {
            UIMessage("Couldn't replace armature", $"This model uses bones up to {_needed - 1}, but the new armature only has {_count} bone(s).");
            return undefined;
        }
        
        CmdrCommandRun("armature.replace", [ _armature ]);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("armature.replace", function (_armature)
    {
        var _model = BactaModelGet();
        
        return AppMementoReplace(method({ model: _model }, function (_armature)
        {
            return model.SetArmature(_armature);
        }), _armature, function ()
        {
            if (AppSelectionGetType() == "bone" && AppSelectionGetIndex() >= BactaModelGet().GetBoneCount())
            {
                return "";
            }
            
            return AppSelectionGet();
        });
    }, _options);
}