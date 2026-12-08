// Feather disable all

function AppHistoryLabel(_entry)
{
    static _cache = {  };
    
    var _command = _entry.command;
    var _name = _cache[$ _command];
    
    if (_name == undefined)
    {
        var _parts = string_split(_command, ".");
        var _verb = string_capitalize(array_pop(_parts));
        var _resource = "";
        
        var _p = 0;
        repeat (array_length(_parts))
        {
            var _part = _parts[_p];
            var _word = "";
            
            var _c = 1;
            repeat (string_length(_part))
            {
                var _char = string_char_at(_part, _c);
                
                if (_c > 1 && _char != string_lower(_char))
                {
                    _word += " ";
                }
                
                _word += _char;
                _c++;
            }
            
            _resource += ((_resource != "") ? " " : "") + string_capitalize(_word);
            _p++;
        }
        
        _name = (_resource != "") ? $"{_verb} {_resource}" : _verb;
        _cache[$ _command] = _name;
    }
    
    var _memento = _entry.memento;
    var _index = _memento[$ "index"];
    var _select = _memento[$ "select"];
    
    if (!is_numeric(_index) && is_string(_select))
    {
        var _segments = string_split(_select, ":");
        var _last = _segments[array_length(_segments) - 1];
        
        if (_last != "" && string_digits(_last) == _last)
        {
            _index = real(_last);
        }
    }
    
    if (is_numeric(_index))
    {
        _name += $" {_index}";
    }
    
    var _values = _memento[$ "values"];
    
    if (is_struct(_values))
    {
        var _fields = struct_get_names(_values);
        var _count = array_length(_fields);
        
        if (_count > 0)
        {
            array_sort(_fields, true);
            
            var _shown = array_create(min(_count, 3), "");
            array_copy(_shown, 0, _fields, 0, array_length(_shown));
            
            _name += " (" + string_join_ext(", ", _shown) + ((_count > 3) ? ", ..." : "") + ")";
        }
    }
    
    return _name;
}