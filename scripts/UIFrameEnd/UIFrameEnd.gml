// Feather disable all

/// 
/// End a UI frame
///
function UIFrameEnd()
{
    static _system = __UISystem();
    
    with (_system)
    {
        __UIDropEnd();
        
        if (__fontPushed)
        {
            ImGuiPopFont();
            __fontPushed = false;
        }
        
        __imGuiContext.FrameEnd();
    }
}