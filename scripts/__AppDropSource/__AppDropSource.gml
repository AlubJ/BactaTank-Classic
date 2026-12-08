// Feather disable all

function __AppDropSource()
{
    static _result = { hovering: false, dropped: false, files: [  ], x: 0, y: 0 };
    
    _result.hovering = PaneDropHover();
    _result.dropped = PaneDropDropped();
    
    _result.x = display_mouse_get_x() - window_get_x();
    _result.y = display_mouse_get_y() - window_get_y();
    
    array_resize(_result.files, 0);
    
    if (_result.dropped)
    {
        var _files = PaneDropFiles();
        
        if (is_array(_files))
        {
            array_copy(_result.files, 0, _files, 0, array_length(_files));
        }
    }
    
    return _result;
}