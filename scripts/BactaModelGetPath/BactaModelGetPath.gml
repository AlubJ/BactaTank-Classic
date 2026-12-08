// Feather disable all

function BactaModelGetPath()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        return __modelPath;
    }
}