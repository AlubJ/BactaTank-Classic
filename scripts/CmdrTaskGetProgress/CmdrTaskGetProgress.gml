// Feather disable all

///
/// Progress of the running task from 0 to 1.
///
function CmdrTaskGetProgress()
{
    static _system = __CmdrSystem();
    
    var _task = _system.__task;
    
    if (_task == undefined)
    {
        return 0;
    }
    
    return (_task.step + _task.stepProgress) / array_length(_task.steps);
}