function AppInspectorWindow() : UIWindow("window.inspector", "Inspector") constructor
{
    __shortcutScope = "window.model";
    
    __inspectors = {
        texture: new AppTextureInspector(),
        material: new AppMaterialInspector(),
        bone: new AppBoneInspector(),
        locator: new AppLocatorInspector(),
        gameModel: new AppGameModelInspector(),
        layer: new AppLayerInspector(),
        mesh: new AppMeshInspector(),
    };
    
    static deinit = function ()
    {
        var _names = struct_get_names(__inspectors);
        
        var _i = 0;
        repeat (array_length(_names))
        {
            __inspectors[$ _names[_i]].Destroy();
            _i++;
        }
    }
    
    static render = function (_width, _height)
    {
        if (!BactaModelIsOpen())
        {
            ImGuiText("There is no model currently open.");
            return;
        }
        
        var _inspector = __inspectors[$ AppSelectionGetType()];
        
        if (_inspector == undefined)
        {
            ImGuiText("Nothing selected.");
            return;
        }
        
        _inspector.Render(AppSelectionGetIndex());
        
        __RenderDrop();
    }
    
    static __dropTypes = {
        texture: { extensions: [ "dds", "png" ], command: "texture.replace.file", name: "a texture" },
        material: { extensions: [ "bmat" ], command: "material.replace.file", name: "a material" },
        locator: { extensions: [ "bloc" ], command: "locator.replace.file", name: "a locator" },
        mesh: { extensions: [ "bmesh" ], command: "mesh.replace.file", name: "a mesh" },
    };
    
    static __RenderDrop = function ()
    {
        var _type = __dropTypes[$ AppSelectionGetType()];
        
        if (_type == undefined)
        {
            return;
        }
        
        var _drop = UIDropTargetWindow("inspector", 10, { index: AppSelectionGetIndex() });
        
        if (_drop != undefined && __AppDropAccept(_drop.files, _type.extensions, _type.name))
        {
            CmdrCommandRun(_type.command, [ _drop.data.index, _drop.files[0] ]);
        }
    }
}