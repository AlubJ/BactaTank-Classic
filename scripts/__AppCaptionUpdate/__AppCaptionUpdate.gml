// Feather disable all

function __AppCaptionUpdate()
{
    static _system = __AppSystem();
    
    var _serial = BactaModelGetSerial();
    var _path = BactaModelGetPath();
    var _dirty = BactaModelIsDirty();
    
    with (_system)
    {
        if (__captionSerial == _serial && __captionPath == _path && __captionDirty == _dirty)
        {
            return;
        }
        
        __captionSerial = _serial;
        __captionPath = _path;
        __captionDirty = _dirty;
    }
    
    if (!BactaModelIsOpen())
    {
        window_set_caption(APP_NAME);
        return;
    }
    
    var _name = "Untitled";
    if (_path != "")
    {
        _name = filename_change_ext(filename_name(_path), "");
    }
    
    if (_dirty)
    {
        _name += "*";
    }
    
    window_set_caption($"{_name} - {APP_NAME}");
}