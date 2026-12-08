function __UIModalTask() : UIModal() constructor
{
    static init = function ()
    {
        UICursorSet(cr_hourglass);
    }
    
    static deinit = function ()
    {
        UICursorSet(cr_default);
    }
    
    static render = function (_width, _height)
    {
        if (!CmdrTaskIsRunning())
        {
            UIModalClose();
            return;
        }
        
        var _progress = CmdrTaskGetProgress();
        
        UIHeader(CmdrTaskGetTitle(), fa_center);
        
        ImGuiTextWrapped(CmdrTaskGetDescription());
        ImGuiSpacing();
        ImGuiProgressBar(_progress, -1, 0, $"{floor(_progress * 100)}%");
        
        if (CmdrTaskIsCancellable())
        {
            ImGuiSpacing();
            ImGuiSpacing();
            UIAlignCenter(100);
            
            if (ImGuiButton("Cancel", 100) || UIModalCancelPressed())
            {
                CmdrTaskCancel();
            }
        }
    }
}