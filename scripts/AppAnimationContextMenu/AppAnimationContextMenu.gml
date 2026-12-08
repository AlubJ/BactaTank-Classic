function AppAnimationContextMenu() : UIContextMenu() constructor
{
    __entry = undefined;
    
    static init = function (_entry = undefined)
    {
        __entry = _entry;
    }
    
    static render = function ()
    {
        if (__entry != undefined)
        {
            ImGuiTextDisabled(__entry.name);
            ImGuiSpacing();
            ImGuiSeparator();
            
            if (ImGuiMenuItem("Play Animation"))
            {
                AppPreviewSetActive(__entry);
            }
            
            if (ImGuiMenuItem("Remove", CutterBindGet("preview.remove")))
            {
                CmdrCommandRun("preview.remove", [ __entry ]);
            }
            
            ImGuiSeparator();
        }
        
        AppPreviewMenuItems();
    }
}