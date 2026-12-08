function AppInitFileCommands()
{
    CmdrCommandAdd("file.new", function (_template = undefined)
    {
        if (_template == undefined)
        {
            UIModalOpen("modal.newModel");
            return;
        }
        
        AppModelOpen(_template, true);
    }, { allowDuringTask: false });
    
    CmdrCommandAdd("file.open", function (_path = undefined)
    {
        _path ??= StashDialogOpen("Open Model", [ "bmodel" ]);
        
        if (_path != "")
        {
            AppModelOpen(_path);
        }
    }, { allowDuringTask: false });
    
    CmdrCommandAdd("file.save", function ()
    {
        var _path = BactaModelGetPath();
        
        if (string_lower(StashFilenameExt(_path)) == ".bmodel")
        {
            AppModelSave(_path);
        }
        else
        {
            CmdrCommandRun("file.save.as");
        }
    }, { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false });
    
    CmdrCommandAdd("file.save.as", function ()
    {
        var _current = BactaModelGetPath();
        var _name = (_current != "") ? filename_change_ext(filename_name(_current), "") : "model";
        var _path = StashDialogSave("Save Model", [ "bmodel" ], _name, filename_path(_current));
        
        if (_path == "")
        {
            return;
        }
        
        if (string_lower(StashFilenameExt(_path)) != ".bmodel")
        {
            _path += ".bmodel";
        }
        
        AppModelSave(_path);
    }, { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false });
    
    CmdrCommandAdd("file.import", function (_path = undefined)
    {
        if (_path == undefined)
        {
            _path = StashDialogOpen("Import Model", [ "ghg", "gsc" ]);
            
            if (_path == "")
            {
                return;
            }
        }
        
        AppModelOpen(_path);
    }, { allowDuringTask: false });
    
    CmdrCommandAdd("file.export", function ()
    {
        UIModalOpen("modal.exportModel");
    }, { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false });
}