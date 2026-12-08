// Feather disable all

function __UIModalError() : UIModal() constructor
{
    __title = "";
    __message = "";
    __confirmLabel = "Ok";
    __copyLabel = "Copy";
    
    static init = function(_title, _message, _confirmLabel, _copyLabel)
    {
        __title = _title;
        __message = _message;
        __confirmLabel = _confirmLabel;
        __copyLabel = _copyLabel;
    }
    
    static render = function(_width, _height)
    {
        UIHeader(__title, fa_center);
        
        ImGuiSetNextWindowSizeConstraints(0, 0, 1000000, PaneGetHeight() * 0.5);
        
        if (ImGuiBeginChild("Message", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY))
        {
            ImGuiTextWrapped(__message);
        }
        ImGuiEndChild();
        
        ImGuiSpacing();
        
        var _count = (__copyLabel == undefined) ? 1 : 2;
        var _buttonWidth = 100;
        var _spacing = 8;
        var _total = _count * _buttonWidth + (_count - 1) * _spacing;
        
        ImGuiSetCursorPosX((_width - _total) * 0.5);
        
        if (ImGuiButton(__confirmLabel, _buttonWidth))
        {
            UIModalClose(true);
        }
        
        if (__copyLabel != undefined)
        {
            ImGuiSameLine();
            
            if (ImGuiButton(__copyLabel, _buttonWidth))
            {
                clipboard_set_text(__message);
            }
        }
        
        if (UIModalAcceptPressed() || UIModalCancelPressed())
        {
            UIModalClose(true);
        }
    }
}