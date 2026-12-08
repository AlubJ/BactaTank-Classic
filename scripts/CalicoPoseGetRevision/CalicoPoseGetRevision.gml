// Feather disable all

function CalicoPoseGetRevision()
{
    static _system = __CalicoSystem();
    
    return _system.__poseRevision;
}