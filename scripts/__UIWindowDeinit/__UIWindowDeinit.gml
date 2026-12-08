// Feather disable all

function __UIWindowDeinit(_window)
{
    if (!_window.__initialised) return;
    
    _window.__initialised = false;
    _window.deinit();
}