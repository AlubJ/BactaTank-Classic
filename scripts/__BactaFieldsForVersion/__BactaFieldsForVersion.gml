// Feather disable all

function __BactaFieldsForVersion(_table, _version)
{
    var _out = [  ];
    
    var _i = 0;
    repeat (array_length(_table))
    {
        if ((_table[_i][$ "minVersion"] ?? 0) <= _version)
        {
            array_push(_out, _table[_i]);
        }
        
        _i++;
    }
    
    return _out;
}