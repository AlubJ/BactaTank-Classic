// Feather disable all

function __CmdrTaskEnd(_success, _error = "")
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        var _task = __task;
        
        __task = undefined;
        
        if (is_callable(_task.cleanup))
        {
            _task.cleanup();
        }
        
        if (is_callable(__taskEndHandler))
        {
            __taskEndHandler(_success);
        }
        
        if (is_callable(_task.onFinish))
        {
            _task.onFinish(_success, _error);
        }
    }
}