function AppLayerInspector() : AppInspector("Layer") constructor
{
    __preview = new AppModelPreview();
    
    static __typeItems = [ "Static", "Skinned" ];
    static __typeIcons = [ "icon.material.static", "icon.material.skinned" ];
    
    static __Get = function (_model, _index)
    {
        return _model.GetLayer(_index);
    }
    
    static __Render = function (_model, _layer)
    {
        __preview.Render(__index, method({ index: __index }, function (_renderer, _model)
        {
            _renderer.PushStaticLayer(_model, index);
            return _model.GetLayerBounds(index);
        }));
        
        ImGuiSpacing();
        
        if (ImGuiBeginChild("LayerEditor", 0, -1, ImGuiChildFlags.Border))
        {
            __RenderGeneral(_layer);
            __RenderPlacements(_model, _layer);
            
            UIGroupBegin("Issues");
            AppIssuesRender([ $"model:layer:{__index}" ]);
            UIGroupEnd();
        }
        
        ImGuiEndChild();
    }
    
    static __RenderGeneral = function (_layer)
    {
        UIGroupBegin("General");
        UIFormBegin(110);
        
        var _name = UIRowText("Name", _layer.name);
        
        if (UIChanged())
        {
            __edit.Apply("layer.set", [ __index ], { name: _name }, __SetValues);
        }
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __RenderPlacements = function (_model, _layer)
    {
        var _placements = _layer.placements;
        var _gameModelItems = AppListItems("gameModel");
        var _boneItems = AppListItems("bone");
        var _advanced = ReggieGet("interface", "advancedMaterialEditing");
        var _action = undefined;
        static _slotNames = [ "Static", "Skinned", "Static Blend", "Skinned Blend" ];
        
        UIGroupBegin("Placements");
        
        UIListBegin("placements", "Add Placement", array_length(_gameModelItems) > 0)
        
        var _p = 0;
        repeat (array_length(_placements))
        {
            var _placement = _placements[_p];
            var _title = (_placement.model >= 0 && _placement.model < array_length(_gameModelItems)) ? _gameModelItems[_placement.model] : $"Placement {_p}";
            
            UIListItemBegin(_p, _title);
            UIFormBegin(110);
            
            var _gameModel = UIRowCombo("Game Model", _placement.model, _gameModelItems);
            
            if (UIChanged())
            {
                __ApplyPlacement(_p, { model: _gameModel });
            }
            
            var _type = UIRowComboIcons("Type", _placement.skinned ? 1 : 0, __typeItems, __typeIcons);
            
            if (UIChanged())
            {
                __ApplyPlacement(_p, { skinned: (_type == 1), bone: (_type == 0) ? max(_placement.bone, 0) : _placement.bone });
            }
            
            ImGuiBeginDisabled(_placement.skinned);
            
            var _bone = UIRowCombo("Bone", _placement.bone, _boneItems);
            
            if (UIChanged())
            {
                __ApplyPlacement(_p, { bone: _bone });
            }
            
            ImGuiEndDisabled();
            
            UIRowValue("Slot", _slotNames[_placement.GetSlot(_model)]);
            
            if (UIChanged())
            {
                __ApplyPlacement(_p, { blend: _blend });
            }
            
            if (_advanced)
            {
                var _flags = UIRowInt("Visibility Flags", _placement.flags, 1, 0, 255);
                
                if (UIChanged())
                {
                    __ApplyPlacement(_p, { flags: _flags });
                }
            }
            
            UIFormEnd();
            UIListItemEnd();
            
            _p++;
        }
        
        var _result = UIListEnd();
        
        if (_result.reorder != undefined)
        {
            _action = [ "layer.placement.move", [ __index, _result.reorder.from, _result.reorder.to ] ];
        }
        
        if (_result.removed >= 0)
        {
            _action = [ "layer.placement.remove", [ __index, _result.removed ] ];
        }
        
        if (_result.added)
        {
           _action = [ "layer.placement.add", [ __index, new BactaLayerPlacement(0, true, -1, 4) ] ];
        }
        
        UIGroupEnd();
        
        if (_action != undefined)
        {
            CmdrCommandRun(_action[0], _action[1]);
        }
    }
    
    static __ApplyPlacement = function (_placement, _values)
    {
        __edit.Apply("layer.placement.set", [ __index, _placement ], _values, __SetPlacementValues);
    }
    
    static __SetValues = function (_model, _args, _values)
    {
        return _model.SetLayerValues(_args[0], _values);
    }
    
    static __SetPlacementValues = function (_model, _args, _values)
    {
        return _model.SetPlacementValues(_args[0], _args[1], _values);
    }
    
    static Destroy = function ()
    {
        __preview.Destroy();
    }
}