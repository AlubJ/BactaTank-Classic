// Feather disable all

function CalicoPoseClear()
{
    static _system = __CalicoSystem();
    
    if (_system.__pose == undefined)
    {
        return;
    }
    
    _system.__pose = undefined;
    _system.__poseRevision++;
}