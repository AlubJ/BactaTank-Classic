// Feather disable all

function __CmdrTick()
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        if (__task == undefined)
        {
            return;
        }
        
        var _start = get_timer();
        
        do
        {
            if (__task.cancelRequested)
            {
                __CmdrTaskEnd(false);
                return;
            }
            
            var _step = __task.steps[__task.step];
            var _run = _step.run;
            var _result = undefined;
            
            try
            {
                _result = _run();
            }
            catch (_e)
            {
                var _message = is_struct(_e) ? _e.message : string(_e);
                var _error = $"Failed during `{_step.label}`: {_message}";
                
                __CmdrTrace($"Task `{__task.title}` {string_lower(string_char_at(_error, 1))}{string_delete(_error, 1, 1)}");
                
                if (is_struct(_e))
                {
                    __CmdrTrace(_e.longMessage);
                    __CmdrTrace(string(_e.stacktrace));
                }
                
                __CmdrTaskEnd(false, _error);
                return;
            }
            
            if (is_bool(_result))
            {
                if (!_result)
                {
                    __CmdrTaskEnd(false);
                    return;
                }
            }
            else if (is_real(_result) && _result < 1)
            {
                __task.stepProgress = clamp(_result, 0, 1);
                return;
            }
            
            __task.step++;
            __task.stepProgress = 0;
            
            if (__task.step >= array_length(__task.steps))
            {
                __CmdrTaskEnd(true);
                return;
            }
            
            __task.description = __task.steps[__task.step].label;
        }
        until ((get_timer() - _start) > CMDR_TASK_BUDGET_MS * 1000);
    }
}