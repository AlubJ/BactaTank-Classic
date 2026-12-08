// Feather disable all

function BactaModelIsDirty()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        if (__model != undefined && __modelSavedRevision != __modelRevision)
        {
            return true;
        }
        
        return false;
    }
}