// Feather disable all

function __AppPreviewName(_path)
{
    var _name = string_upper(filename_change_ext(filename_name(_path), ""));
    var _length = string_length(_name);
    
    if (_length > 3 && string_copy(_name, _length - 2, 3) == "_PC")
    {
        _name = string_copy(_name, 1, _length - 3);
    }
    
    return _name;
}