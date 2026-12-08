// Feather disable all

function Initter() constructor
{
    __functions = [  ];
    __functionLogs = [  ];
    
    __log = "";
    
    __step = 0;
    
    static Add = function(_method, _log)
    {
        array_push(__functions, _method);
        array_push(__functionLogs, _log);
    }
    
    static Run = function()
    {
        if (__step >= array_length(__functions))
        {
            return;
        }
        
        if (is_method(__functions[__step]))
        {
            __functions[__step]();
            __log += __functionLogs[__step] + "\n";
        }
        
        __step++;
    }
    
    static GetLog = function()
    {
        return __log;
    }
}