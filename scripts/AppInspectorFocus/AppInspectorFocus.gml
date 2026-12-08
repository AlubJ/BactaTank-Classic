// Feather disable all

function AppInspectorFocus()
{
    var _window = UIWindowGet("context.model", "window.inspector");
    
    if (_window != undefined && _window.open)
    {
        ImGuiSetWindowFocus(_window.getName());
    }
    
    var _window = UIWindowGet("context.model", "window.model");
    
    if (_window != undefined && _window.open)
    {
        ImGuiSetWindowFocus(_window.getName());
    }
}