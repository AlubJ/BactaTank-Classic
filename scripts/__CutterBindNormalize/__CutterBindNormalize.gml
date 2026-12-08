// Feather disable all

function __CutterBindNormalize(_bind)
{
    static _system = __CutterSystem();
    
    if (!is_string(_bind))
    {
        return undefined;
    }
    
    if (_bind == "")
    {
        return "";
    }
    
    var _ctrl = false;
    var _alt = false;
    var _shift = false;
    var _key = "";
    
    var _parts = string_split(_bind, "+", true);
    
    var _i = 0;
    repeat (array_length(_parts))
    {
        var _part = string_lower(string_trim(_parts[_i]));
        
        switch (_part)
        {
            case "ctrl":
                _ctrl = true;
                break;
            case "alt":
                _alt = true;
                break;
            case "shift":
                _shift = true;
                break;
            default:
                if (_key != "")
                {
                    return undefined;
                }
                
                _key = _part;
                break;
        }
        
        _i++;
    }
    
    if (_key == "")
    {
        return undefined;
    }
    
    var _normalized = undefined;
    var _names = variable_struct_get_names(_system.__keyboardMappings);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        if (string_lower(_names[_i]) == _key)
        {
            _normalized = _names[_i];
            break;
        }
        
        _i++;
    }
    
    if (_normalized == undefined)
    {
        return undefined;
    }
    
    return (_ctrl ? "Ctrl+" : "") + (_alt ? "Alt+" : "") + (_shift ? "Shift+" : "") + _normalized;
}