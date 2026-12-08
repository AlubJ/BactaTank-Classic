// Feather disable all

function __UIWindowSetOpen(_window, _open)
{
    if (_window.open == _open) return;
    
    _window.open = _open;
    
    if (!_open)
    {
        __UIWindowDeinit(_window);
    }
}