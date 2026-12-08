// Feather disable all

function BactaModelGet()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        return __model;
    }
}