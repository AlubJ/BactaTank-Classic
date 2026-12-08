function __AppTick()
{
    GXDebugEndFrame();
    __AppPreviewTick();
    __AppCaptionUpdate();
    
    if (CutterEnabledGet())
    {
        if (mouse_check_button_pressed(mb_side1))
        {
            CmdrCommandRun("edit.selection.back");
        }
        
        if (mouse_check_button_pressed(mb_side2))
        {
            CmdrCommandRun("edit.selection.forward");
        }
    }
    
    if (UILayoutConsumeChanged())
    {
        ReggieSet("interface", "layout", UILayoutGet());
        ReggieSave();
    }
}