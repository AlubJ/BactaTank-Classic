// Feather disable all

function ReggieLoad()
{
    static _system = __ReggieSystem();
    
    with (_system)
    {
        __raw = {  };
        var _result = 0;
        
        if (file_exists(__configFile))
        {
            var _buffer = buffer_load(__configFile);
            var _jsonString = buffer_read(_buffer, buffer_text);
            buffer_delete(_buffer);
            
            try
            {
                var _parsed = json_parse(_jsonString);
                
                if (is_struct(_parsed))
                {
                    __raw = _parsed;
                    _result = 2;
                }
            }
            catch (_e) { }
            
            if (_result != 2)
            {
                _result = 1;
                file_copy(__configFile, __configFile + ".bad");
            }
        }
        
        var _sections = variable_struct_get_names(__configDefinitions);
        
        for (var _i = 0; _i < array_length(_sections); _i++)
        {
            var _properties = variable_struct_get_names(__configDefinitions[$ _sections[_i]]);
            
            for (var _j = 0; _j < array_length(_properties); _j++)
            {
                __ReggieResolve(_sections[_i], _properties[_j]);
            }
        }
        
        return _result;
    }
}