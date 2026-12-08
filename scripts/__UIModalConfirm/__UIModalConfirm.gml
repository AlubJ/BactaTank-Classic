// Feather disable all

function __UIModalConfirm() : UIModal() constructor
{
    __title = "";
    __message = "";
    __confirmLabel = "Ok";
    __cancelLabel = undefined;
    
    static init = function(_title, _message, _confirmLabel, _cancelLabel)
    {
        __title = _title;
        __message = _message;
        __confirmLabel = _confirmLabel;
        __cancelLabel = _cancelLabel;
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
        
        var _count = (__cancelLabel == undefined) ? 1 : 2;
        var _buttonWidth = 100;
        var _spacing = 8;
        var _total = _count * _buttonWidth + (_count - 1) * _spacing;
        
        ImGuiSetCursorPosX((_width - _total) * 0.5);
        
        if (ImGuiButton(__confirmLabel, _buttonWidth))
        {
            UIModalClose(true);
        }
        
        if (__cancelLabel != undefined)
        {
            ImGuiSameLine();
            
            if (ImGuiButton(__cancelLabel, _buttonWidth))
            {
                UIModalClose(false);
            }
        }
        
        if (UIModalAcceptPressed())
        {
            UIModalClose(true);
        }
        else if (UIModalCancelPressed())
        {
            UIModalClose(__cancelLabel == undefined);
        }
    }
}