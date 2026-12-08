function AppViewportWindow() : UIWindow("window.viewport", "Viewport") constructor
{
    __shortcutScope = "window.viewport";
    __viewportReturn = {  };
    
    __camera = undefined;
    __renderer = undefined;
    __view = undefined;
    __model = undefined;
    __revision = -1;
    __poseRevision = -1;
    
    // Display options
    __showGrid = true;
    __showBones = true;
    __locatorMode = 1;
    __toolbarWidth = 0;
    __selection = "";
    __colors = {  };
    
    static __colorKeys = [ "gridColor", "boneColor", "boneColorSelected", "boneConnectedColor", "boneConnectedColorSelected", "locatorColor", "locatorColorSelected" ];
    static __boneWidth = 2;
    static __boneSize = 4;
    
    static __gridRenderItem = { vertexBuffer: CalicoPrimitiveGet(CALICO_PRIMITIVE_GRID), color: [ 0.35, 0.35, 0.35, 1 ] }
    
    static init = function ()
    {
        __camera = new CalicoCamera();
        __renderer = new CalicoRenderer(__camera);
        __view = new CalicoView();
        __view.SetRenderer(__renderer);
        __view.SetClearColor(c_black, 0);
        __model = undefined;
        __revision = -1;
        
        __PushStatic();
    }
    
    static deinit = function ()
    {
        __view.Destroy();
        
        CalicoRelease(self);
    }
    
    static render = function (_width, _height)
    {
        var _selection = AppSelectionGet();
        
        if (__ColorsChanged() || BactaModelGetRevision() != __revision || _selection != __selection || CalicoPoseGetRevision() != __poseRevision)
        {
            __revision = BactaModelGetRevision();
            __selection = _selection;
            __poseRevision = CalicoPoseGetRevision();
            __PushStatic();
        }
        
        var _model = BactaModelGet();
        
        if (_model != __model)
        {
            __model = _model;
            __renderer.ResetLayerVisibility();
            __revision = -1;
            
            CalicoShapeWeightsSet(__model, [  ]);
            CalicoPoseClear();
            
            if (__model != undefined)
            {
                ResetCamera();
            }
        }
        
        if (BactaModelGetRevision() != __revision)
        {
            __revision = BactaModelGetRevision();
            __PushStatic();
        }
        
        __RenderToolbar();
        
        if (ImGuiBeginChild("Viewport", 0, 0, ImGuiChildFlags.Border))
        {
            UIViewport(__view.GetSurface(), 0, 0, __viewportReturn);
            
            __camera.Navigate(__viewportReturn);
            __view.Resize(__viewportReturn.width, __viewportReturn.height);
            __view.Render();
        }
        
        ImGuiEndChild();
    }
    
    static __RenderToolbar = function ()
    {
        UIAlignRight(__toolbarWidth);
        var _startX = ImGuiGetCursorPosX();
        var _changed = false;
        
        if (UIIconButton("viewport.save", "icon.save", "Save View as PNG" + AppBindTooltip("viewport.save", "window.viewport")))
        {
            CmdrCommandRun("viewport.save", [ self ]);
        }
        
        ImGuiSameLine(0, 4);
        
        var _grid = UIIconToggle("viewport.grid", "icon.grid.toggle", "Toggle Grid", __showGrid);
        
        if (_grid != __showGrid)
        {
            __showGrid = _grid;
            _changed = true;
        }
        
        ImGuiSameLine(0, 4);
        
        var _locators = UIIconEnum("viewport.locators", "icon.locator.toggle", "Locators", __locatorMode, 3, ["Hidden", "On Top", "In Scene"]);
        
        if (_locators != __locatorMode)
        {
            __locatorMode = _locators;
            _changed = true;
        }
        
        if (UIItemRightClicked())
        {
            ImGuiOpenPopup("ViewportLocators");
        }
        
        ImGuiSameLine(0, 4);
        
        var _bones = UIIconToggle("viewport.bones", "icon.bone.toggle", "Toggle Bones", __showBones);
        
        if (_bones != __showBones)
        {
            __showBones = _bones;
            _changed = true;
        }
        
        ImGuiSameLine(0, 4);
        
        if (UIIconButton("viewport.layers", "icon.layers", "Viewer Layers"))
        {
            ImGuiOpenPopup("ViewportLayers");
        }
        
        ImGuiSameLine(0, 0);
        
        __toolbarWidth = ImGuiGetCursorPosX() - _startX;
        ImGuiNewLine();
        
        __RenderLayersPopup();
        __RenderLocatorsPopup();
        
        if (_changed)
        {
            __PushStatic();
        }
    }
    
    static __RenderLayersPopup = function ()
    {
        if (!ImGuiBeginPopup("ViewportLayers"))
        {
            return;
        }
        
        ImGuiTextDisabled("Viewer Layers");
        ImGuiSpacing();
        ImGuiSeparator();
        
        if (__model == undefined)
        {
            ImGuiText("No model open.");
        }
        else
        {
            var _layers = AppListItems("layer");
            var _count = array_length(_layers);
            
            var _i = 0;
            repeat (_count)
            {
                var _visible = __renderer.GetLayerVisible(_i);
                var _name = __model.GetLayer(_i).name;
                
                if (UIToggleItem(_layers[_i], _visible, "icon.checkmark.toggle") != _visible)
                {
                    if (keyboard_check(vk_control))
                    {
                        var _l = 0;
                        repeat (_count)
                        {
                            __renderer.SetLayerVisible(_l, _l == _i);
                            _l++;
                        }
                    }
                    else
                    {
                        __renderer.SetLayerVisible(_i, !_visible);
                    }
                }
                
                _i++;
            }
            
            ImGuiSeparator();
            
            if (ImGuiMenuItem("Reset Layers", CutterBindGet("viewport.layers.reset", "window.viewport")))
            {
                CmdrCommandRun("viewport.layers.reset", [ self ]);
            }
        }
        
        ImGuiEndPopup();
    }
    
    static __RenderLocatorsPopup = function ()
    {
        if (!ImGuiBeginPopup("ViewportLocators"))
        {
            return;
        }
        
        ImGuiTextDisabled("Viewer Locators");
        ImGuiSpacing();
        ImGuiSeparator();
        
        var _labels = ["Hidden", "On Top", "In Scene"];
        
        var _i = 0;
        repeat (3)
        {
            if (UIToggleItem(_labels[_i], __locatorMode == _i) && __locatorMode != _i)
            {
                __locatorMode = _i;
                __PushStatic();
            }
            
            _i++;
        }
        
        ImGuiEndPopup();
    }
    
    static ResetCamera = function ()
    {
        if (__model != undefined)
        {
            var _bounds = __model.GetBounds();
            __camera.Reset(_bounds.boundsMin, _bounds.boundsMax);
        }
    }
    
    static ResetScene = function ()
    {
        __renderer.GetScene().Reset();
    }
    
    static ResetLayers = function ()
    {
        __renderer.ResetLayerVisibility();
    }
    
    static SaveImage = function ()
    {
        UIModalOpen("modal.saveView");
    }
    
    static __ColorsChanged = function ()
    {
        var _changed = false;
        
        var _i = 0;
        repeat (array_length(__colorKeys))
        {
            var _key = __colorKeys[_i];
            var _color = ReggieGet("viewport", _key);
            
            if (!array_equals(_color, __colors[$ _key] ?? [  ]))
            {
                __colors[$ _key] = variable_clone(_color);
                _changed = true;
                
                if (_key == "gridColor")
                {
                    __gridRenderItem.color = __colors[$ _key];
                }
            }
            
            _i++;
        }
        
        return _changed;
    }
    
    static __PushStatic = function ()
    {
        __renderer.FlushStatic();
        
        if (__showGrid)
        {
            __renderer.PushStaticItem(__gridRenderItem);
        }
        
        if (__model == undefined)
        {
            return;
        }
        
        __renderer.PushStaticModel(__model);
        
        var _worlds = CalicoPoseGetWorlds(__model);
        
        if (__locatorMode != 0)
        {
            __PushLocators(_worlds);
        }
        
        if (__showBones)
        {
            __PushBones(_worlds);
        }
        else
        {
            CalicoRelease(self);
        }
    }
    
    static __PushLocators = function (_worlds)
    {
        var _bounds = __model.GetBounds();
        var _min = _bounds.boundsMin;
        var _max = _bounds.boundsMax;
        var _size = max(0.01, point_distance_3d(_min[0], _min[1], _min[2], _max[0], _max[1], _max[2]) * 0.05);
        var _scale = matrix_build(0, 0, 0, 0, 0, 0, _size, _size, _size);
        var _selected = (AppSelectionGetType() == "locator") ? AppSelectionGetIndex() : -1;
        
        var _i = 0;
        repeat (__model.GetLocatorCount())
        {
            if (_i != _selected)
            {
                __PushLocator(_i, _worlds, _scale, __colors.locatorColor);
            }
            
            _i++;
        }
        
        if (_selected >= 0 && _selected < __model.GetLocatorCount())
        {
            __PushLocator(_selected, _worlds, _scale, __colors.locatorColorSelected);
        }
    }
    
    static __PushLocator = function (_index, _worlds, _scale, _color)
    {
        var _locator = __model.GetLocator(_index);
        var _world = (_locator.bone >= 0 && _locator.bone < array_length(_worlds)) ? matrix_multiply(_locator.matrix, _worlds[_locator.bone]) : _locator.matrix;
        
        __renderer.PushStaticItem({
            vertexBuffer: CalicoPrimitiveGet(CALICO_PRIMITIVE_CURSOR),
            matrix: matrix_multiply(_scale, _world),
            color: _color,
            overlay: (__locatorMode == 1),
        });
    }
    
    static __PushBones = function (_worlds)
    {
        CalicoRelease(self);
        
        var _count = array_length(_worlds);
        
        if (_count == 0)
        {
            return;
        }
        
        var _selected = (AppSelectionGetType() == "bone") ? AppSelectionGetIndex() : -1;
        var _color = __colors.boneColor;
        var _selectedColor = __colors.boneColorSelected;
        var _connectedColor = __colors.boneConnectedColor;
        var _connectedSelectedColor = __colors.boneConnectedColorSelected;
        var _builder = new CalicoScreenBuilder();
        
        var _i = 0;
        repeat (_count)
        {
            if (_i != _selected)
            {
                __AddBoneLine(_builder, _worlds, _i, _connectedColor);
            }
            
            _i++;
        }
        
        if (_selected >= 0 && _selected < _count)
        {
            __AddBoneLine(_builder, _worlds, _selected, _connectedSelectedColor);
        }
        
        _i = 0;
        repeat (_count)
        {
            if (_i != _selected)
            {
                _builder.AddPoint(__BonePosition(_worlds, _i), _color, __boneSize);
            }
            
            _i++;
        }
        
        if (_selected >= 0 && _selected < _count)
        {
            _builder.AddPoint(__BonePosition(_worlds, _selected), _selectedColor, __boneSize);
        }
        
        var _handle = _builder.Build("ViewportBones");
        
        if (_handle == -1)
        {
            return;
        }
        
        CalicoResourceRegister(self, CALICO_RESOURCE_VERTEX_BUFFER, _handle);
        
        __renderer.PushStaticItem({
            interface: CALICO_INTERFACE_SCREEN,
            vertexBuffer: _handle,
            overlay: true,
        });
    }
    
    static __AddBoneLine = function (_builder, _worlds, _index, _color)
    {
        var _parent = __model.GetBone(_index).parent;
        
        if (_parent >= 0 && _parent < array_length(_worlds))
        {
            _builder.AddLine(__BonePosition(_worlds, _index), __BonePosition(_worlds, _parent), _color, __boneWidth);
        }
    }
    
    static __BonePosition = function (_worlds, _index)
    {
        var _world = _worlds[_index];
        return [ _world[12], _world[13], _world[14] ];
    }
    
    static GetCamera = function ()
    {
        return __camera;
    }
    
    static GetRenderer = function ()
    {
        return __renderer;
    }
    
    static GetViewSize = function ()
    {
        return (__view != undefined) ? [ __view.GetWidth(), __view.GetHeight() ] : [ 512, 512 ];
    }
    
    static SyncPose = function ()
    {
        if (CalicoPoseGetRevision() != __poseRevision)
        {
            __poseRevision = CalicoPoseGetRevision();
            __PushStatic();
        }
    }
}