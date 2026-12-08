// Feather disable all

function CmdrTaskStart(_title, _steps, _options = undefined)
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        if (__task != undefined)
        {
            __CmdrWarn("A task is already running.");
            return false;
        }
        
        if (!is_array(_steps) || array_length(_steps) == 0)
        {
            __CmdrError("A task needs at least one step.");
            return false;
        }
        
        var _i = 0;
        repeat (array_length(_steps))
        {
            var _step = _steps[_i];
            
            if (!is_struct(_step) || !is_string(_step[$ "label"]) || !is_callable(_step[$ "run"]))
            {
                __CmdrError($"Task step {_i} must be a struct with a `label` string and a `run` function.");
                return false;
            }
            
            _i++;
        }
        
        if (!is_callable(__taskStartHandler))
        {
            __CmdrWarn("No task handlers are set, this task will run without a progress modal.");
        }
        
        var _opt = is_struct(_options) ? _options : {  };
        
        __task = {
            title: _title,
            steps: _steps,
            step: 0,
            stepProgress: 0,
            description: _steps[0].label,
            cancellable: _opt[$ "cancellable"] ?? true,
            cancelRequested: false,
            onFinish: _opt[$ "onFinish"],
            cleanup: _opt[$ "cleanup"],
        };
        
        if (is_callable(__taskStartHandler))
        {
            __taskStartHandler();
        }
        
        return true;
    }
}