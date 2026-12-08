function AppPreferencesModal() : UIModal() constructor
{
    __themes = UIThemesGet();
    __selectedIndex = -1;
    
    __keybinds = {
        __order: [
            [ "__file", "File Menu" ],
            [ "__edit", "Edit Menu" ],
            [ "__model", "Model" ],
            [ "__window", "Window Menu" ],
            [ "__viewport", "Viewport" ],
            [ "__preview", "Animation Preview" ],
        ],
        __file: [
            [ "file.new", "global" ],
            [ "file.open", "global" ],
            [ "file.save", "global" ],
            [ "file.save.as", "global" ],
            [ "file.import", "global" ],
            [ "file.export", "global" ],
        ],
        __edit: [
            [ "edit.undo", "global" ],
            [ "edit.redo", "global" ],
            [ "edit.selection.back", "global" ],
            [ "edit.selection.forward", "global" ],
            [ "edit.resource.replace", "global" ],
            [ "edit.resource.reload", "global" ],
            [ "edit.resource.remove", "global" ],
            [ "edit.resource.duplicate", "global" ],
            [ "edit.resource.export", "global" ],
            [ "edit.preferences.open", "global" ],
        ],
        __model: [
            [ "texture.new", "global" ],
            [ "texture.import", "global" ],
            [ "texture.export.all", "global" ],
            [ "material.new", "global" ],
            [ "material.import", "global" ],
            [ "material.export.all", "global" ],
            [ "mesh.import", "global" ],
            [ "armature.import", "global" ],
            [ "armature.export", "global" ],
            [ "locator.new", "global" ],
            [ "locator.import", "global" ],
            [ "locator.export.all", "global" ],
            [ "gameModel.new", "global" ],
            [ "layer.new", "global" ],
        ],
        __window: [
            [ "window.console.toggle", "global" ],
            [ "window.layout.reset", "global" ],
        ],
        __viewport: [
            [ "viewport.camera.reset", "global" ],
            [ "viewport.scene.reset", "global" ],
            [ "viewport.save", "global" ],
            [ "viewport.layers.reset", "global" ],
            [ "uvViewer.export", "global" ],
        ],
        __preview: [
            [ "preview.open", "global" ],
            [ "preview.open.folder", "global" ],
            [ "preview.clear", "global" ],
            [ "preview.play.toggle", "global" ],
            [ "preview.stop", "global" ],
            [ "preview.record", "global" ],
            [ "preview.frame.previous", "global" ],
            [ "preview.frame.next", "global" ],
            [ "preview.remove", "global" ],
        ],
    }
    
    static __antiAliasingValues = [ 0, 2, 4, 8 ];
    static __frameRates = [ 30, 60, 90, 120, 144 ];
    static __frameRateNames = [ "30", "60", "90", "120", "144" ];
    
    static __AntiAliasingNames = function ()
    {
        static _names = [ "Off", "2x", "4x", "8x" ];
        
        var _result = array_create(4, "");
        
        var _i = 0;
        repeat (4)
        {
            var _value = __antiAliasingValues[_i];
            var _supported = (_value == 0) || ((display_aa & _value) != 0);
            
            _result[_i] = _supported ? _names[_i] : $"{_names[_i]} (unsupported)";
            _i++;
        }
        
        return _result;
    }
    
    static init = function()
    {
        __selectedIndex = array_get_index(__themes, UIThemeGetCurrent());
    }
    
    static render = function(_width, _height)
    {
        if (ImGuiBeginTabBar("##PreferencesTabs"))
        {
            if (ImGuiBeginTabItem("Editor"))
            {
                if (ImGuiBeginChild("EditorChild", 0, -1, ImGuiChildFlags.Border))
                {
                    ImGuiSeparatorText("Interface");
                    
                    UIFormBegin(220);
                    
                    var _restore = UIRowCheckbox("Restore Window Layout", ReggieGet("interface", "restoreLayout"), false);
                    ImGuiSetItemTooltip("Opens the windows as you left them when closing. Resetting the Layout goes back to the default.");
                    
                    if (UIWidgetCommitted())
                    {
                        ReggieSet("interface", "restoreLayout", _restore);
                        ReggieSave();
                    }
                    
                    UIFormEnd();
                    
                    ImGuiSeparatorText("Inspector");
                    
                    UIFormBegin(220);
                    
                    var _advanced = UIRowCheckbox("Advanced Material Editing", ReggieGet("interface", "advancedMaterialEditing"), false);
                    ImGuiSetItemTooltip("Shows every material field, including ones that can break a material if set wrong.");
                    
                    if (UIWidgetCommitted())
                    {
                        ReggieSet("interface", "advancedMaterialEditing", _advanced);
                        ReggieSave();
                    }
                    
                    UIFormEnd();
                    
                    ImGuiSeparatorText("Viewport");
                    
                    UIFormBegin(220);
                    
                    __Color("Grid Color", "gridColor");
                    __Color("Bone Color", "boneColor");
                    __Color("Bone Color Selected", "boneColorSelected");
                    __Color("Bone Connected Color", "boneConnectedColor");
                    __Color("Bone Connected Color Selected", "boneConnectedColorSelected");
                    __Color("Locator Color", "locatorColor");
                    __Color("Locator Color Selected", "locatorColorSelected");
                    
                    UIFormEnd();
                    
                    ImGuiSeparatorText("Display");
                    
                    UIFormBegin(220);
                    
                    var _aaIndex = max(0, array_get_index(__antiAliasingValues, ReggieGet("display", "antiAliasing")));
                    var _aa = UIRowCombo("Anti-Aliasing", _aaIndex, __AntiAliasingNames(), 0);
                    
                    if (_aa != _aaIndex)
                    {
                        ReggieSet("display", "antiAliasing", __antiAliasingValues[_aa]);
                        ReggieSave();
                        AppDisplayApply();
                    }
                    
                    var _vsync = UIRowCheckbox("VSync", ReggieGet("display", "vsync"), true);
                    
                    if (UIWidgetCommitted())
                    {
                        ReggieSet("display", "vsync", _vsync);
                        ReggieSave();
                        AppDisplayApply();
                    }
                    
                    var _rateIndex = max(0, array_get_index(__frameRates, ReggieGet("display", "frameRate")));
                    var _rate = UIRowCombo("Frame Rate", _rateIndex, __frameRateNames, 1);
                    ImGuiSetItemTooltip("How often BactaTank's frame updates. Animation playback speed isn't affected.");
                    
                    if (_rate != _rateIndex)
                    {
                        ReggieSet("display", "frameRate", __frameRates[_rate]);
                        ReggieSave();
                        AppFrameRateApply();
                    }
                    
                    UIFormEnd();
                }
                
                ImGuiEndChild();
                
                ImGuiEndTabItem();
            }
            
            if (ImGuiBeginTabItem("Themes"))
            {
                if (ImGuiBeginChild("ThemesChild", 0, -1, ImGuiChildFlags.Border))
                {
                    if (ImGuiBeginTable("ThemesTable", 2, ImGuiTableFlags.ScrollY, 0, 0))
                    {
                        ImGuiTableSetupScrollFreeze(0, 1);
                        
                        ImGuiTableSetupColumn(" Theme", ImGuiTableColumnFlags.WidthStretch, 0.75);
                        ImGuiTableSetupColumn("Author", ImGuiTableColumnFlags.WidthStretch, 0.25);
                        ImGuiTableHeadersRow();
                        
                        var _i = 0;
                        repeat (array_length(__themes))
                        {
                            ImGuiTableNextRow();
                            ImGuiTableSetColumnIndex(0);
                            
                            var _selected = (_i == __selectedIndex);
                            
                            if (ImGuiSelectable($" {__themes[_i]}##{_i}", _selected, ImGuiSelectableFlags.SpanAllColumns | ImGuiSelectableFlags.AllowDoubleClick))
                            {
                                __selectedIndex = _i;
                                
                                if (UIThemeGetCurrent() != __themes[__selectedIndex] && ImGuiIsMouseDoubleClicked(ImGuiMouseButton.Left))
                                {
                                    UIThemeSet(__themes[__selectedIndex]);
                                    ReggieSet("interface", "theme", __themes[__selectedIndex]);
                                    ReggieSave();
                                }
                            }
                            
                            ImGuiTableSetColumnIndex(1);
                            ImGuiText($"{UIThemeGetAuthor(__themes[_i])}");
                            
                            _i++;
                        }
                        
                        ImGuiEndTable();
                    }
                }
                
                ImGuiEndChild();
                
                ImGuiEndTabItem();
            }
            
            if (ImGuiBeginTabItem("Keybinds"))
            {
                if (ImGuiBeginChild("KeybindsChild", 0, -1, ImGuiChildFlags.Border))
                {
                    UIFormBegin(220);
                    
                    var _i = 0;
                    
                    repeat (array_length(__keybinds.__order))
                    {
                        ImGuiSeparatorText(__keybinds.__order[_i][1]);
                        
                        var _j = 0;
                        repeat (array_length(__keybinds[$ __keybinds.__order[_i][0]]))
                        {
                            var _bind = __keybinds[$ __keybinds.__order[_i][0]][_j][0];
                            var _scope = __keybinds[$ __keybinds.__order[_i][0]][_j][1];
                            
                            var _newBind = UIRowKeybind(CutterBindGetCommonName(_bind, _scope), CutterBindGet(_bind, _scope), CutterBindGetDefault(_bind, _scope));
                            
                            if (UIWidgetCommitted())
                            {
                                var _error = CutterConflictFind(_newBind, _scope);
                                if (array_length(_error) > 0)
                                {
                                    UIMessage("Error!", "Conflicting keybinds found.");
                                }
                                else
                                {
                                    CutterBindSet(_bind, _newBind, _scope);
                                    ReggieSet("interface", "keybinds", CutterBindsExport());
                                    ReggieSave();
                                }
                            }
                            
                            _j++;
                        }
                        
                        _i++;
                    }
                    
                    UIFormEnd();
                }
                
                ImGuiEndChild();
                
                ImGuiEndTabItem();
            }
            
            ImGuiEndTabBar();
        }
        
        if (UIModalCancelPressed())
        {
            UIModalClose(true);
        }
    }
    
    static __Color = function (_label, _key)
    {
        var _color = UIRowColor(_label, ReggieGet("viewport", _key), ReggieGetDefault("viewport", _key));
        
        if (UIChanged())
        {
            ReggieSet("viewport", _key, _color);
            ReggieSave();
        }
    }
}