function AppModelWindow() : UIWindow("window.model", "Model") constructor
{
    __shortcutScope = "window.model";
    
    static render = function (_width, _height)
    {
        if (!BactaModelIsOpen())
        {
            ImGuiText("There is no model currently open.");
            return;
        }
        
        ImGuiText(AppModelGetName());
        
        if (BactaModelGet().IsReadOnly())
        {
            ImGuiSameLine();
            ImGuiTextDisabled("(scenes are read only)");
        }
        
        ImGuiSpacing();
        
        if (ImGuiBeginChild("Model", -1, -1, ImGuiChildFlags.Border))
        {
            var _model = BactaModelGet();
            
            if (UITreeGroupBegin("textures", "Textures", false, 20, 18, true))
            {
                var _items = AppListItems("texture");
                
                var _i = 0;
                repeat (array_length(_items))
                {
                    var _row = UITreeItem(_i, _items[_i], "icon.image", UI_TREE_ICON_NONE, true, AppSelectionIsSelected("texture", _i));
                    
                    if (_row.clicked)
                    {
                        AppSelectionClick("texture", _i);
                    }
                    
                    if (_row.rightClicked)
                    {
                        AppSelectionClick("texture", _i, true);
                        UIContextMenuOpen("contextMenu.modelAttribute");
                    }
                    
                    _i++;
                }
                
                if (array_length(_items) <= 0)
                {
                    ImGuiTextDisabled($"There are no textures in this model.");
                }
            }
            
            var _result = UITreeGroupEnd(true);
            
            if (_result.drop != undefined && __AppDropAccept(_result.drop.files, [ "dds", "png" ], "Textures"))
            {
                __AppDropImport("texture.import", _result.drop.files, _result.drop.data.index);
            }
            
            if (_result.reorder != undefined)
            {
                CmdrCommandRun("texture.move", [ _result.reorder.from, _result.reorder.to ]);
            }
            
            if (_result.rightClicked)
            {
                UIContextMenuOpen("contextMenu.modelAttribute", [ "texture" ]);
            }
            
            if (UITreeGroupBegin("materials", "Materials", false, 20, 18, true))
            {
                var _items = AppListItems("material");
                var _icons = AppListIcons("material");
                
                var _i = 0;
                repeat (array_length(_items))
                {
                    var _row = UITreeItem(_i, _items[_i], _icons[_i], UI_TREE_ICON_NONE, true, AppSelectionIsSelected("material", _i));
                    
                    if (_row.clicked)
                    {
                        AppSelectionClick("material", _i);
                    }
                    
                    if (_row.rightClicked)
                    {
                        AppSelectionClick("material", _i, true);
                        UIContextMenuOpen("contextMenu.modelAttribute");
                    }
                    
                    _i++;
                }
                
                if (array_length(_items) <= 0)
                {
                    ImGuiTextDisabled($"There are no materials in this model.");
                }
            }
            
            _result = UITreeGroupEnd(true);
            
            if (_result.drop != undefined && __AppDropAccept(_result.drop.files, [ "bmat" ], "Materials"))
            {
                __AppDropImport("material.import", _result.drop.files, _result.drop.data.index);
            }
            
            if (_result.reorder != undefined)
            {
                CmdrCommandRun("material.move", [ _result.reorder.from, _result.reorder.to ]);
            }
            
            if (_result.rightClicked)
            {
                UIContextMenuOpen("contextMenu.modelAttribute", [ "material" ]);
            }
            
            if (UITreeGroupBegin("meshes", "Meshes", false, 20, 18, true))
            {
                var _items = AppListItems("mesh");
                
                var _i = 0;
                repeat (array_length(_items))
                {
                    var _row = UITreeItem(_i, _items[_i], "icon.mesh", UI_TREE_ICON_NONE, true, AppSelectionIsSelected("mesh", _i));
                    
                    if (_row.clicked)
                    {
                        AppSelectionClick("mesh", _i);
                    }
                    
                    if (_row.rightClicked)
                    {
                        AppSelectionClick("mesh", _i, true);
                        UIContextMenuOpen("contextMenu.modelAttribute");
                    }
                    
                    _i++;
                }
            }
            
            _result = UITreeGroupEnd(true);
            
            if (_result.reorder != undefined)
            {
                CmdrCommandRun("mesh.move", [ _result.reorder.from, _result.reorder.to ]);
            }
            
            if (_result.drop != undefined && __AppDropAccept(_result.drop.files, [ "bmesh" ], "Meshes"))
            {
                __AppDropImport("mesh.import", _result.drop.files, _result.drop.data.index);
            }
            
            if (_result.rightClicked)
            {
                UIContextMenuOpen("contextMenu.modelAttribute", [ "mesh" ]);
            }
            
            if (UITreeGroupBegin("bones", "Bones", false, 20, 18, false))
            {
                var _items = AppListItems("bone");
                
                var _i = 0;
                repeat (array_length(_items))
                {
                    var _bone = _model.GetBone(_i);
                    var _row = UITreeItem(_i, _items[_i], "icon.bone", UI_TREE_ICON_NONE, true, AppSelectionIsSelected("bone", _i));
                    
                    if (_row.clicked)
                    {
                        AppSelectionClick("bone", _i);
                    }
                    
                    if (_row.rightClicked)
                    {
                        AppSelectionClick("bone", _i, true);
                        UIContextMenuOpen("contextMenu.modelAttribute");
                    }
                    
                    _i++;
                }
                
                if (array_length(_items) <= 0)
                {
                    ImGuiTextDisabled($"There are no bones in this model.");
                }
            }
            
            _result = UITreeGroupEnd();
            
            if (_result.rightClicked)
            {
                UIContextMenuOpen("contextMenu.modelAttribute", [ "bone" ]);
            }
            
            if (UITreeGroupBegin("locators", "Locators", false, 20, 18, true))
            {
                var _items = AppListItems("locator");
                
                var _i = 0;
                repeat (array_length(_items))
                {
                    var _locator = _model.GetLocator(_i);
                    var _row = UITreeItem(_i, _items[_i], "icon.locator", UI_TREE_ICON_NONE, true, AppSelectionIsSelected("locator", _i));
                    
                    if (_row.clicked)
                    {
                        AppSelectionClick("locator", _i);
                    }
                    
                    if (_row.rightClicked)
                    {
                        AppSelectionClick("locator", _i, true);
                        UIContextMenuOpen("contextMenu.modelAttribute");
                    }
                    
                    _i++;
                }
                
                if (array_length(_items) <= 0)
                {
                    ImGuiTextDisabled($"There are no locators in this model.");
                }
            }
            
            _result = UITreeGroupEnd(true);
            
            if (_result.drop != undefined && __AppDropAccept(_result.drop.files, [ "bloc" ], "Locators"))
            {
                __AppDropImport("locator.import", _result.drop.files, _result.drop.data.index);
            }
            
            if (_result.reorder != undefined)
            {
                CmdrCommandRun("locator.move", [ _result.reorder.from, _result.reorder.to ]);
            }
            
            if (_result.rightClicked)
            {
                UIContextMenuOpen("contextMenu.modelAttribute", [ "locator" ]);
            }
            
            if (UITreeGroupBegin("gameModels", "Game Models", false, 20, 18, true))
            {
                var _items = AppListItems("gameModel");
                
                var _i = 0;
                repeat (array_length(_items))
                {
                    var _row = UITreeItem(_i, _items[_i], "icon.model", UI_TREE_ICON_NONE, true, AppSelectionIsSelected("gameModel", _i));
                    
                    if (_row.clicked)
                    {
                        AppSelectionClick("gameModel", _i);
                    }
                    
                    if (_row.rightClicked)
                    {
                        AppSelectionClick("gameModel", _i, true);
                        UIContextMenuOpen("contextMenu.modelAttribute");
                    }
                    
                    _i++;
                }
                
                if (array_length(_items) <= 0)
                {
                    ImGuiTextDisabled($"There are no game models in this model.");
                }
            }
            
            _result = UITreeGroupEnd();
            
            if (_result.reorder != undefined)
            {
                CmdrCommandRun("gameModel.move", [ _result.reorder.from, _result.reorder.to ]);
            }
            
            if (_result.rightClicked)
            {
                UIContextMenuOpen("contextMenu.modelAttribute", [ "gameModel" ]);
            }
            
            if (UITreeGroupBegin("layers", "Layers", false, 20, 18, true))
            {
                var _items = AppListItems("layer");
                
                var _i = 0;
                repeat (array_length(_items))
                {
                    var _row = UITreeItem(_i, _items[_i], "icon.layers", UI_TREE_ICON_NONE, true, AppSelectionIsSelected("layer", _i));
                    
                    if (_row.clicked)
                    {
                        AppSelectionClick("layer", _i);
                    }
                    
                    if (_row.rightClicked)
                    {
                        AppSelectionClick("layer", _i, true);
                        UIContextMenuOpen("contextMenu.modelAttribute");
                    }
                    
                    _i++;
                }
                
                if (array_length(_items) <= 0)
                {
                    ImGuiTextDisabled($"There are no layers in this model.");
                }
            }
            
            _result = UITreeGroupEnd();
            
            if (_result.reorder != undefined)
            {
                CmdrCommandRun("layer.move", [ _result.reorder.from, _result.reorder.to ]);
            }
            
            if (_result.rightClicked)
            {
                UIContextMenuOpen("contextMenu.modelAttribute", [ "layer" ]);
            }
        }
        
        ImGuiEndChild();
    }
}