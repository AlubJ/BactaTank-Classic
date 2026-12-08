// Feather disable all

/// @param extensions An array of file extensions
function PaneDropFilter(_extensions)
{
    if (is_array(_extensions))
    {
        var _list = "";
        var _i = 0;
        
        repeat (array_length(_extensions))
        {
            _list += string(_extensions[_i]) + ";";
            _i++;
        }
        
        _extensions = _list;
    }

    return __PaneDropFilter(_extensions);
}