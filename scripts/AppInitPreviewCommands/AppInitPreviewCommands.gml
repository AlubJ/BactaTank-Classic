function AppInitPreviewCommands()
{
    CmdrCommandAdd("preview.open", function (_paths = undefined)
    {
        if (!BactaModelIsOpen())
        {
            UIMessage("Couldn't open animation", "Open a model before opening animations.");
            return;
        }
        
        if (_paths == undefined)
        {
            var _path = StashDialogOpen("Open Animation", [ "an3", "bsa" ], filename_path(BactaModelGetPath()));
            
            if (_path == "")
            {
                return;
            }
            
            _paths = [ _path ];
        }
        else if (is_string(_paths))
        {
            _paths = [ _paths ];
        }
        
        AppPreviewLoadFiles(_paths);
    }, { allowDuringTask: false });
    
    CmdrCommandAdd("preview.open.folder", function (_directory = undefined)
    {
        if (!BactaModelIsOpen())
        {
            UIMessage("Couldn't open animations", "Open a model before opening animations.");
            return;
        }
        
        if (_directory == undefined)
        {
            var _path = StashDialogOpen("Open Animation Folder (pick any file in it)", [ "an3", "bsa" ], filename_path(BactaModelGetPath()));
            
            if (_path == "")
            {
                return;
            }
            
            _directory = filename_path(_path);
        }
        
        AppPreviewLoadFolder(_directory);
    }, { allowDuringTask: false });
    
    CmdrCommandAdd("preview.remove", function (_entry = undefined)
    {
        AppPreviewRemove(_entry ?? AppPreviewGetActive());
    }, { allowDuringTask: true });
    
    CmdrCommandAdd("preview.clear", function ()
    {
        AppPreviewClear();
    }, { allowDuringTask: true });
    
    CmdrCommandAdd("preview.play.toggle", function ()
    {
        AppPreviewSetPlaying(!AppPreviewIsPlaying());
    }, { allowDuringTask: true });
    
    CmdrCommandAdd("preview.record", function ()
    {
        if (AppPreviewGetActive() == undefined)
        {
            return;
        }
        
        UIModalOpen("modal.record");
    }, { allowDuringTask: false });;
    
    CmdrCommandAdd("preview.stop", function ()
    {
        AppPreviewStop();
    }, { allowDuringTask: true });
    
    CmdrCommandAdd("preview.frame.next", function ()
    {
        AppPreviewStep(1);
    }, { allowDuringTask: true });
    
    CmdrCommandAdd("preview.frame.previous", function ()
    {
        AppPreviewStep(-1);
    }, { allowDuringTask: true });
}