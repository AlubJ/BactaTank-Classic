// Feather disable all

function __AppSelectionIsValid(_selected)
{
    var _parts = string_split(_selected, ":");
    
    if (array_length(_parts) != 3)
    {
        return false;
    }
    
    var _index = real(_parts[2]);
    
    return (_index >= 0 && _index < AppResourceGetCount(_parts[1]));
}