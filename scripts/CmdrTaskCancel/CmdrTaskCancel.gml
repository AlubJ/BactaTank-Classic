// Feather disable all

function CmdrTaskCancel(_force = false)
{
    static _system = __CmdrSystem();
    
    var _task = _system.__task;
    
    if (_task == undefined)
    {
        return false;
    }
    
    if (!_task.cancellable && !_force)
    {
        return false;
    }
    
    _task.cancelRequested = true;
    
    return true;
}