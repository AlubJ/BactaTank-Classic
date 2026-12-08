function __BactaClassTask() constructor
{
    __error = "";
    __cursor = 0;
    
    static Run = function()
    {
        var _steps = GetSteps();
        
        var _i = 0;
        repeat (array_length(_steps))
        {
            var _result = undefined;
            
            do
            {
                _result = _steps[_i].run();
                
                if (is_bool(_result) && !_result)
                {
                    return undefined;
                }
            }
            until (!is_real(_result) || _result >= 1);
            
            _i++;
        }
        
        return true;
    }
    
    static GetError = function()
    {
        return __error;
    }
}