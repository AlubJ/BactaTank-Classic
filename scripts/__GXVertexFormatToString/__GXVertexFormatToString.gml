// Feather disable all

function __GXVertexFormatToString(_layout)
{
    var _result = "";
    var _elements = _layout[$ "elements"];
    
    var _i = 0;
    repeat (array_length(_elements))
    {
        var _element = _elements[_i];
        var _slot = _element[$ "slot"] ?? 0;
        
        if (_element[$ "skip"] != undefined)
        {
            _result += $"skip:{_element[$ "slot"]}:{_slot};";
        }
        else
        {
            var _index = _element[$ "index"] ?? 0;
            var _step = _element[$ "step"] ?? 0;
            _result += $"{_element[$ "semantic"]}{_index}:{_element[$ "type"]}:{_slot}:{_step};";
        }
        
        _i++;
    }
    
    return _result;
}