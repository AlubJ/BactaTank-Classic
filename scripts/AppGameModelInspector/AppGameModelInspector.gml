function AppGameModelInspector() : AppInspector("Game Model") constructor
{
    __preview = new AppModelPreview();
    
    static __Get = function (_model, _index)
    {
        return _model.GetGameModel(_index);
    }
    
    static __Render = function (_model, _gameModel)
    {
        __preview.Render(__index, method({ index: __index }, function (_renderer, _model)
        {
            _renderer.PushStaticGameModel(_model, index);
            return _model.GetGameModelBounds(index);
        }));
        
        ImGuiSpacing();
        
        if (ImGuiBeginChild("GameModelEditor", 0, -1, ImGuiChildFlags.Border))
        {
            __RenderGeneral(_gameModel);
            __RenderEntries(_model, _gameModel);
            __RenderPlacedOn(_model);
            __RenderIssues(_gameModel);
        }
        
        ImGuiEndChild();
    }
    
    static __RenderGeneral = function (_gameModel)
    {
        UIGroupBegin("General");
        UIFormBegin(110);
        
        var _name = UIRowText("Name", _gameModel.name);
        
        if (UIChanged())
        {
            __edit.Apply("gameModel.set", [ __index ], { name: _name }, __SetValues);
        }
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __RenderEntries = function (_model, _gameModel)
    {
        var _entries = _gameModel.entries;
        var _meshItems = AppListItems("mesh");
        var _materialItems = AppListItems("material");
        var _action = undefined;
        
        UIGroupBegin("Entries");
        
        UIListBegin("entries", "Add Entry")
        
        var _e = 0;
        repeat (array_length(_entries))
        {
            var _entry = _entries[_e];
            
            UIListItemBegin(_e, $"Entry {_e}");
            UIFormBegin(110);
            
            var _mesh = UIRowCombo("Mesh", _entry.mesh, _meshItems);
            
            if (UIChanged())
            {
                __ApplyEntry(_e, { mesh: _mesh });
            }
            
            var _material = UIRowComboIcons("Material", _entry.material, _materialItems, AppListIcons("material"));
            
            if (UIChanged())
            {
                __ApplyEntry(_e, { material: _material });
            }
            
            UIFormEnd();
            UIListItemEnd();
            
            _e++;
        }
        
        var _result = UIListEnd();
        
        if (_result.reorder != undefined)
        {
            _action = [ "gameModel.entry.move", [ __index, _result.reorder.from, _result.reorder.to ] ];
        }
        
        if (_result.removed >= 0)
        {
            _action = [ "gameModel.entry.remove", [ __index, _result.removed ] ];
        }
        
        if (_result.added)
        {
            var _defaultMesh = (array_length(_meshItems) > 0) ? 0 : -1;
            var _defaultMaterial = (array_length(_materialItems) > 0) ? 0 : -1;
            
            _action = [ "gameModel.entry.add", [ __index, new BactaGameModelEntry(_defaultMesh, _defaultMaterial) ] ];
        }
        
        UIGroupEnd();
        
        if (_action != undefined)
        {
            CmdrCommandRun(_action[0], _action[1]);
        }
    }
    
    static __RenderPlacedOn = function (_model)
    {
        var _users = _model.GetGameModelUsers(__index);
        var _layerItems = AppListItems("layer");
        
        UIGroupBegin("Placed On");
        
        if (array_length(_users) == 0)
        {
            ImGuiTextDisabled("Not placed on any layer.");
        }
        
        var _i = 0;
        repeat (array_length(_users))
        {
            var _user = _users[_i];
            
            ImGuiPushID(_i);
            
            if (ImGuiSelectable($"{_layerItems[_user.layer]}, placement {_user.index}"))
            {
                AppSelectionSet($"model:layer:{_user.layer}");
            }
            
            ImGuiPopID();
            _i++;
        }
        
        UIGroupEnd();
    }
    
    static __RenderIssues = function (_gameModel)
    {
        var _targets = [ $"model:gameModel:{__index}" ];
        
        var _e = 0;
        repeat (array_length(_gameModel.entries))
        {
            var _target = $"model:mesh:{_gameModel.entries[_e].mesh}";
            
            if (!array_contains(_targets, _target))
            {
                array_push(_targets, _target);
            }
            
            _e++;
        }
        
        UIGroupBegin("Issues");
        AppIssuesRender(_targets);
        UIGroupEnd();
    }
    
    static __ApplyEntry = function (_entry, _values)
    {
        __edit.Apply("gameModel.entry.set", [ __index, _entry ], _values, __SetEntryValues);
    }
    
    static __SetValues = function (_model, _args, _values)
    {
        return _model.SetGameModelValues(_args[0], _values);
    }
    
    static __SetEntryValues = function (_model, _args, _values)
    {
        return _model.SetGameModelEntryValues(_args[0], _args[1], _values);
    }
    
    static Destroy = function ()
    {
        __preview.Destroy();
    }
}