// Feather disable all

function __BactaNU20GapSet(_fields, _at, _bytes)
{
    var _names = struct_get_names(_fields);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        var _name = _names[_i];
        
        if (string_copy(_name, 1, 4) == "unk_")
        {
            var _start = BactaFromHex(string_delete(_name, 1, 4));
            var _run = _fields[$ _name];
            
            if (_at >= _start && _at + array_length(_bytes) <= _start + array_length(_run))
            {
                array_copy(_run, _at - _start, _bytes, 0, array_length(_bytes));
                return;
            }
        }
        
        _i++;
    }
    
    _fields[$ "unk_" + BactaToHex(_at, 3)] = variable_clone(_bytes);
}