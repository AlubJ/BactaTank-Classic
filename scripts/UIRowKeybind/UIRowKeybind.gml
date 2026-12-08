// Feather disable all

function UIRowKeybind(_label, _bind, _default = undefined)
{
    static _system = __UISystem();
    
    with (_system)
    {
        __UIRowBegin(_label, _default != undefined, 54);
        
        var _id = ImGuiGetID("##v");
        var _capturing = (__captureId == _id);
        var _new = _bind;
        var _edited = false;
        
        if (_capturing)
        {
            __captureFrame = ImGuiGetFrameCount();
            
            var _pressed = CutterBindGetLast();
            
            if (_pressed == "Escape")
            {
                __captureId = undefined;
                _capturing = false;
            }
            else if (_pressed != "")
            {
                _new = _pressed;
                _edited = true;
                __captureId = undefined;
                _capturing = false;
            }
        }
        
        ImGuiInputText("##v", _capturing ? "Press a key..." : _bind, ImGuiInputTextFlags.ReadOnly);
        
        ImGuiSameLine(0, 4);
        
        if (ImGuiButton(_capturing ? "Cancel##capture" : "Edit##capture", 50))
        {
            if (_capturing)
            {
                __captureId = undefined;
            }
            else
            {
                __captureId = _id;
                __captureFrame = ImGuiGetFrameCount();
            }
        }
        
        return __UIRowEnd(_new, _edited, _edited, _default);
    }
}