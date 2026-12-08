///
/// Initialise the default config
///
function AppInitConfig()
{
    // Register config filepath
    ReggieSetFilePath(StashDirectoryGetSave() + "config.json");
    
    // Register window config
    ReggieDefine("window", "width", 1366);
    ReggieDefine("window", "height", 768);
    ReggieDefine("window", "maximized", false);
    
    // Directories
    //ReggieDefine("directories", "projects", StashDirectoryGetDocuments() + "BactaTank Classic Projects/");
    
    // Interface
    ReggieDefine("interface", "theme", "Default Dark");
    ReggieDefine("interface", "advancedMaterialEditing", false);
    ReggieDefine("interface", "restoreLayout", false);
    ReggieDefine("interface", "layout", "");
    
    // Keybinds
    ReggieDefine("interface", "keybinds", CutterBindsExport());
    
    // Display
    ReggieDefine("display", "antiAliasing", 0);
    ReggieDefine("display", "vsync", true);
    ReggieDefine("display", "frameRate", 60);
    
    // Previewing
    ReggieDefine("viewport", "gridColor", [ 0.35, 0.35, 0.35, 1 ]);
    ReggieDefine("viewport", "boneColor", [ 1, 1, 1, 1 ]);
    ReggieDefine("viewport", "boneColorSelected", [ 1, 1, 1, 1 ]);
    ReggieDefine("viewport", "boneConnectedColor", [ 1, 0, 0, 1 ]);
    ReggieDefine("viewport", "boneConnectedColorSelected", [ 1, 1, 1, 1 ]);
    ReggieDefine("viewport", "locatorColor", [ 0.2, 0.6, 1, 1 ]);
    ReggieDefine("viewport", "locatorColorSelected", [ 1, 1, 1, 1 ]);
}