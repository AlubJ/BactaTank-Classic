// Feather disable all

function __AppSelectionResolve(_selection, _index = undefined)
{
    if (is_callable(_selection))
    {
        return _selection(_index);
    }
    
    if (_index != undefined && string_char_at(_selection, string_length(_selection)) == ":")
    {
        return _selection + string(_index);
    }
    
    return _selection;
}