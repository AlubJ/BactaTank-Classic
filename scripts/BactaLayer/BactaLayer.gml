// Feather disable all

function BactaLayer() constructor
{
    name = "";
    prefixed = true;
    named = true;
    placements = [  ];
    
    static SetFileName = function(_raw)
    {
        named = true;
        name = _raw;
        prefixed = false;
        
        var _underscore = string_pos("_", _raw);
        
        if (string_copy(_raw, 1, 2) == "TT" && _underscore > 3)
        {
            var _number = string_copy(_raw, 3, _underscore - 3);
            
            if (string_digits(_number) == _number)
            {
                name = string_delete(_raw, 1, _underscore);
                prefixed = true;
            }
        }
    }
    
    static GetFileName = function(_index)
    {
        if (!named && name == "")
        {
            return undefined;
        }
        
        return (prefixed ? $"TT{_index}_" : "") + name;
    }
}