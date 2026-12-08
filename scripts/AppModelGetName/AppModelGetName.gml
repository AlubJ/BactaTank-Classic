// Feather disable all

function AppModelGetName()
{
    var _path = BactaModelGetExportPath();
    
    if (_path == "")
    {
        _path = BactaModelGetPath();
    }
    
    if (_path == "")
    {
        return "Untitled";
    }
    
    var _name = StashFilenameStem(_path);
    
    if (string_upper(string_copy(_name, string_length(_name) - 2, 3)) == "_PC")
    {
        _name = string_copy(_name, 1, string_length(_name) - 3);
    }
    
    return _name;
}