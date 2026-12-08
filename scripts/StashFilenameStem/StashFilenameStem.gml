// Feather disable all

function StashFilenameStem(_path)
{
    var _name = filename_name(_path);
    var _ext = filename_ext(_name);
    
    if (_ext == "" || string_length(_ext) >= string_length(_name))
    {
        return _name;
    }
    
    return string_copy(_name, 1, string_length(_name) - string_length(_ext));
}