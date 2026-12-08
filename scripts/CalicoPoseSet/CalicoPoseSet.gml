// Feather disable all

function CalicoPoseSet(_locals)
{
    static _system = __CalicoSystem();
    
    _system.__pose = _locals;
    _system.__poseRevision++;
}