///
/// Initialise all commands that act on the selected resource
///
function AppInitEditCommands()
{
    static _enabled = function ()
    {
        if (AppSelectionCount() > 1 && action != "remove" && action != "export")
        {
            return false;
        }
        
        return AppModelIsEditable() && AppResourceHasAction(AppSelectionGetType(), action);
    };
    
    CmdrCommandAdd("edit.resource.replace", function ()
    {
        switch (AppSelectionGetType())
        {
            case "texture":
                CmdrCommandRun("texture.replace.file", [ AppSelectionGetIndex() ]);
                break;
            case "material":
                CmdrCommandRun("material.replace.file", [ AppSelectionGetIndex() ]);
                break;
            case "mesh":
                CmdrCommandRun("mesh.replace.file", [ AppSelectionGetIndex() ]);
                break;
            case "bone":
                CmdrCommandRun("armature.import");
                break;
            case "locator":
                CmdrCommandRun("locator.replace.file", [ AppSelectionGetIndex() ]);
                break;
        }
        
        return undefined;
    }, { enabled: method({ action: "replace" }, _enabled), allowDuringTask: false });
    
    CmdrCommandAdd("edit.resource.reload", function ()
    {
        var _type = AppSelectionGetType();
        var _index = AppSelectionGetIndex();
        var _path = AppResourceGetPath(_type, _index);
        
        if (_path == "")
        {
            return undefined;
        }
        
        if (!file_exists(_path))
        {
            UIMessage($"Couldn't reload {_type}", $"{StashFilenameName(_path)} doesn't exist anymore.");
            return undefined;
        }
        
        CmdrCommandRun($"{_type}.replace.file", [ _index, _path, true ]);
        
        return undefined;
    }, { enabled: function () { return AppModelIsEditable() && AppResourceHasAction(AppSelectionGetType(), "reload") && AppResourceGetPath(AppSelectionGetType(), AppSelectionGetIndex()) != ""; }, allowDuringTask: false });
    
    CmdrCommandAdd("edit.resource.duplicate", function ()
    {
        switch (AppSelectionGetType())
        {
            case "texture":
                CmdrCommandRun("texture.duplicate", [ AppSelectionGetIndex() ]);
                break;
            case "material":
                CmdrCommandRun("material.duplicate", [ AppSelectionGetIndex() ]);
                break;
            case "mesh":
                CmdrCommandRun("mesh.duplicate", [ AppSelectionGetIndex() ]);
                break;
            case "locator":
                CmdrCommandRun("locator.duplicate", [ AppSelectionGetIndex() ]);
                break;
            case "gameModel":
                CmdrCommandRun("gameModel.duplicate", [ AppSelectionGetIndex() ]);
                break;
        }
        
        return undefined;
    }, { enabled: method({ action: "duplicate" }, _enabled), allowDuringTask: false });
    
    CmdrCommandAdd("edit.resource.remove", function ()
    {
        var _type = AppSelectionGetType();
        var _indices = AppSelectionGetAll();
        var _count = array_length(_indices);
        var _label = AppSelectionLabel();
        var _text = (_count > 1) ? $"Are you sure you want to remove these {string_lower(_label)}?" : $"Are you sure you want to remove this {string_lower(_label)}?";
        
        if (_type == "gameModel")
        {
            var _uses = 0;
            
            var _i = 0;
            repeat (_count)
            {
                _uses += array_length(BactaModelGet().GetGameModelUsers(_indices[_i]));
                _i++;
            }
            
            if (_uses > 0)
            {
                _text = (_count > 1) ? $"These {string_lower(_label)} are placed on layers {_uses} time(s), those placements will be removed too." : $"This game model is placed on layers {_uses} time(s), those placements will be removed too.";
            }
        }
        else if (_type == "material")
        {
            var _uses = 0;
            
            var _i = 0;
            repeat (_count)
            {
                _uses += array_length(BactaModelGet().GetMaterialUsers(_indices[_i]));
                _i++;
            }
            
            if (_uses > 0)
            {
                _text = (_count > 1) ? $"These {string_lower(_label)} are used by {_uses} game model entries, those entries will be left without a material." : $"This material is used by {_uses} game model entries, those entries will be left without a material.";
            }
        }
        else if (_type == "mesh")
        {
            var _uses = 0;
            
            var _i = 0;
            repeat (_count)
            {
                _uses += array_length(BactaModelGet().GetMeshUsers(_indices[_i]));
                _i++;
            }
            
            if (_uses > 0)
            {
                _text = (_count > 1) ? $"These {string_lower(_label)} are used by {_uses} game model entries, those entries will be removed too." : $"This mesh is used by {_uses} game model entries, those entries will be removed too.";
            }
        }
        else if (_type == "layer")
        {
            _text = (_count > 1) ? $"Are you sure you want to remove these {string_lower(_label)} and their placements?" : "Are you sure you want to remove this layer and its placements?";
        }
        
        UIConfirm($"Remove {_label}", _text, method({ type: _type, indices: _indices }, function ()
        {
            CmdrCommandRun($"{type}.remove", [ indices ]);
        }), undefined, "Remove", "Cancel");
        
        return undefined;
    }, { enabled: method({ action: "remove" }, _enabled), allowDuringTask: false });
    
    CmdrCommandAdd("edit.resource.export", function ()
    {
        if (AppSelectionCount() > 1)
        {
            CmdrCommandRun($"{AppSelectionGetType()}.export.all", [ AppSelectionGetAll() ]);
            return undefined;
        }
        
        switch (AppSelectionGetType())
        {
            case "texture":
                CmdrCommandRun("texture.export", [ AppSelectionGetIndex() ]);
                break;
            case "material":
                CmdrCommandRun("material.export", [ AppSelectionGetIndex() ]);
                break;
            case "mesh":
                CmdrCommandRun("mesh.export", [ AppSelectionGetIndex() ]);
                break;
            case "locator":
                CmdrCommandRun("locator.export", [ AppSelectionGetIndex() ]);
                break;
            case "bone":
                CmdrCommandRun("armature.export");
                break;
        }
        
        return undefined;
    }, { enabled: method({ action: "export" }, _enabled), allowDuringTask: false });
    
    CmdrCommandAdd("edit.selection.back", function ()
    {
        AppSelectionHistoryStep(-1);
    }, { enabled: function () { return __AppSelectionHistoryFind(-1) >= 0; }, allowDuringTask: false });
    
    CmdrCommandAdd("edit.selection.forward", function ()
    {
        AppSelectionHistoryStep(1);
    }, { enabled: function () { return __AppSelectionHistoryFind(1) >= 0; }, allowDuringTask: false });
    
    CmdrCommandAdd("edit.preferences.open", function ()
    {
        UIModalOpen("modal.preferences");
    }, { allowDuringTask: false });
}