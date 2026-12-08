// Feather disable all

function CalicoPoseGet()
{
    static _system = __CalicoSystem();
    
    return _system.__pose;
}