// Feather disable all

function __AppDropFallback(_files)
{
    // Textures load as tasks, so they go after the others to not block them
    static _order = [ "file.import", "armature.import", "material.import", "mesh.import", "locator.import", "texture.import", "preview.open" ];
    
    var _model = BactaModelGet();
    var _groups = {  };
    
    var _i = 0;
    repeat (array_length(_files))
    {
        var _file = _files[_i];
        var _extension = string_lower(filename_ext(_file));
        
        if (_model != undefined && _model.IsReadOnly() && !array_contains([ ".ghg", ".gsc", ".an3", ".bsa" ], _extension))
        {
            UIMessage("Read only", "Scenes can be viewed but not edited, so files can't be added to them.");
            return;
        }
        
        var _command = undefined;
        
        switch (_extension)
        {
            case ".ghg":
            case ".gsc":
                _command = "file.import";
                break;
            
            case ".bmodel":
                _command = "file.open";
                break;
            
            case ".dds":
            case ".png":
                _command = "texture.import";
                break;
            
            case ".bmesh":
                _command = "mesh.import";
                break;
            
            case ".bmat":
                _command = "material.import";
                break;
            
            case ".bloc":
                _command = "locator.import";
                break;
            
            case ".barm":
                _command = "armature.import";
                break;
            
            case ".an3":
            case ".bsa":
                _command = "preview.open";
                break;
        }
        
        if (_command != undefined)
        {
            if (!struct_exists(_groups, _command))
            {
                _groups[$ _command] = [  ];
            }
            
            array_push(_groups[$ _command], _file);
        }
        
        _i++;
    }
    
    if (struct_exists(_groups, "file.import"))
    {
        CmdrCommandRun("file.import", [ _groups[$ "file.import"][0] ]);
        return;
    }
    
    if (struct_exists(_groups, "file.open"))
    {
        CmdrCommandRun("file.open", [ _groups[$ "file.open"][0] ]);
        return;
    }
    
    if (!BactaModelIsOpen() && struct_names_count(_groups) > 0)
    {
        UIMessage("Couldn't add file", "Open a model before adding files to it.");
        return;
    }
    
    _i = 1;
    repeat (array_length(_order) - 1)
    {
        var _paths = _groups[$ _order[_i]];
        
        if (_paths != undefined)
        {
            switch (_order[_i])
            {
                case "armature.import":
                    CmdrCommandRun("armature.import", [ _paths[0] ]);
                    break;
                
                case "preview.open":
                    CmdrCommandRun("preview.open", [ _paths ]);
                    break;
                
                default:
                    CmdrCommandRun(_order[_i], [ (array_length(_paths) == 1) ? _paths[0] : _paths, -1 ]);
                    break;
            }
        }
        
        _i++;
    }
}