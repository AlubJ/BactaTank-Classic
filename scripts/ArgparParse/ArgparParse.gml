// Feather disable all

///
/// Parses the parameters passed into the game.
///
// ArgparParse
function ArgparParse()
{
    static _system = __ArgparSystem();
    
    with (_system)
    {
        var _argCount = parameter_count();
        
        var _i = 1;
        while (_i < _argCount)
        {
            var _token = parameter_string(_i);
            _i++;
            
            if (_token == "-game")
            {
                _i++;
                continue;
            }
            
            if (string_starts_with(_token, "-") && !string_starts_with(_token, ARGPAR_PARAMETER_PREFIX))
            {
                continue;
            }
            
            if (!string_starts_with(_token, ARGPAR_PARAMETER_PREFIX))
            {
                var _positional = __ArgparFindParam("default");
                
                if (!is_undefined(_positional))
                {
                    __parsedParameters[$ _positional.name] = _token;
                }
                else
                {
                    __ArgparTrace($"Unknown parameter `{_token}`");
                }
                
                continue;
            }
            
            var _name = string_delete(_token, 1, string_length(ARGPAR_PARAMETER_PREFIX));
            var _param = __ArgparFindParam(_name);
            
            if (is_undefined(_param))
            {
                __ArgparTrace($"Unknown parameter `{_name}`");
                continue;
            }
            
            var _values = [  ];
            var _valid = true;
            
            for (var _t = 0; _t < _param.parameterCount; _t++)
            {
                if (_i >= _argCount)
                {
                    __ArgparWarn($"Missing value for parameter `{_param.name}`");
                    _valid = false;
                    break;
                }
                
                var _raw = parameter_string(_i);
                _i++;
                
                if (_param.types[_t] == ty_real)
                {
                    var _number = __ArgparTryReal(_raw);
                    
                    if (is_undefined(_number))
                    {
                        __ArgparWarn($"Parameter `{_param.name}` expects a number but got `{_raw}`");
                        _valid = false;
                        continue;
                    }
                    
                    _raw = _number;
                }
                
                array_push(_values, _raw);
            }
            
            if (!_valid) continue
            
            if (array_length(_values) == 0)
            {
                __parsedParameters[$ _param.name] = true;
            }
            else if (array_length(_values) == 1)
            {
                __parsedParameters[$ _param.name] = _values[0];
            }
            else
            {
                __parsedParameters[$ _param.name] = _values;
            }
        }
        
        __ArgparApplyDefaults();
    }
}