// Feather disable all

function BactaModelMarkUnsaved()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        __modelSavedRevision = -1;
    }
}