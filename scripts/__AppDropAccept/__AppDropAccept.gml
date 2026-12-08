// Feather disable all

function __AppDropAccept(_files, _extensions, _where)
{
    var _model = BactaModelGet();
    
    var _i = 0;
    repeat (array_length(_files))
    {
        var _file = _files[_i];
        var _extension = string_lower(string_delete(filename_ext(_file), 1, 1));
        
        if (_model != undefined && _model.IsReadOnly() && !array_contains([ "ghg", "gsc", "an3", "bsa" ], _extension))
        {
            UIMessage("Read only", "Scenes can be viewed but not edited, files can't be added to them.");
            return false;
        }
        
        if (!array_contains(_extensions, _extension))
        {
            if (_extension == "ghg" || _extension == "gsc" || _extension == "barm")
            {
                __AppDropFallback(_files);
                return false;
            }
            
            UIMessage("Couldn't use file", $"{filename_name(_file)} can't be dropped on {_where}.");
            return false;
        }
        
        _i++;
    }
    
    return true;
}