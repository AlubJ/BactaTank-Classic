// Feather disable all

function BactaMaterialGetTextureFields()
{
    static _fields = undefined;
    
    if (_fields == undefined)
    {
        _fields = [  ];
        
        var _table = __BactaSystem().__nu20MaterialFields;
        
        var _i = 0;
        repeat (array_length(_table))
        {
            if ((_table[_i][$ "ref"] ?? "") == "texture")
            {
                array_push(_fields, _table[_i].name);
            }
            
            _i++;
        }
    }
    
    return _fields;
}