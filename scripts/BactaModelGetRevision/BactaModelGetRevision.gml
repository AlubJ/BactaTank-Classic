// Feather disable all

function BactaModelGetRevision()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        return __modelRevision;
    }
}