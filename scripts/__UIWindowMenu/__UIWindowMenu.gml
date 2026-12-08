function __UIWindowMenu(_context)
{
    if (ImGuiBeginMenu("Window"))
    {
        var _i = 0;
        repeat (array_length(_context.windows))
        {
            var _window = _context.windows[_i];
            
            if (ImGuiMenuItem(_window.title, "", _window.open))
            {
                __UIWindowSetOpen(_window, !_window.open);
            }
            
            _i++;
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Console", CutterBindGet("window.console.toggle"), LaunchConsoleIsOpen()))
        {
            CmdrCommandRun("window.console.toggle");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Reset Layout", CutterBindGet("window.layout.reset")))
        {
            CmdrCommandRun("window.layout.reset");
        }
        
        ImGuiEndMenu();
    }
}