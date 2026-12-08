// Feather disable all

function __UIRenderModals(_depth)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (_depth >= array_length(__modalStack))
        {
            return;
        }
        
        var _entry = __modalStack[_depth];
        var _definition = __modals[$ _entry.uid];
        var _modal = _definition.modal;
        
        if (_definition.fixedSize)
        {
            var _width = _definition.width;
            var _height = _definition.height;
        }
        else
        {
            var _width = PaneGetWidth() * _definition.width;
            var _height = PaneGetHeight() * _definition.height;
        }
        
        var _x = (PaneGetWidth() - _width) * 0.5;
        var _y = (PaneGetHeight() - _height) * 0.5;
        
        var _flags = ImGuiWindowFlags.NoResize | ImGuiWindowFlags.NoMove;
        
        if (!_definition.allowClose)
        {
            _flags |= ImGuiWindowFlags.NoTitleBar;
        }
        
        if (_entry.pendingOpen)
        {
            _entry.pendingOpen = false;
            
            if (!_entry.opened)
            {
                _entry.opened = true;
                __UICallMethod(_modal, _modal.init, _entry.args);
            }
            
            ImGuiOpenPopup(_entry.label);
        }
        
        if (_height <= 0)
        {
            ImGuiSetNextWindowSize(_width, 0, ImGuiCond.Always);
            ImGuiSetNextWindowSizeConstraints(_width, 0, _width, PaneGetHeight() * 0.9);
            ImGuiSetNextWindowPos(PaneGetWidth() * 0.5, PaneGetHeight() * 0.5, ImGuiCond.Always, 0.5, 0.5);
        }
        else
        {
            ImGuiSetNextWindowSize(_width, _height, ImGuiCond.Always);
            ImGuiSetNextWindowPos(_x, _y, ImGuiCond.Always);
        }
        
        var _visible = ImGuiBeginPopupModal(_entry.label, true, _flags);
        
        if (_visible)
        {
            __currentModal = _entry;
            _modal.render(_width, _height);
            __currentModal = undefined;
            
            __UIRenderModals(_depth + 1);
            
            if (_depth == array_length(__modalStack) - 1)
            {
                __UIRenderContextMenu();
            }
            
            if (_entry.closeRequested)
            {
                ImGuiCloseCurrentPopup();
            }
            
            ImGuiEndPopup();
        }
        
        if (_entry.closeRequested || !_visible)
        {
            if (!_visible && !_entry.closeRequested && !_definition.allowClose)
            {
                _entry.pendingOpen = true;
                return;
            }
            
            __UIFinishModals(_depth);
        }
    }
}