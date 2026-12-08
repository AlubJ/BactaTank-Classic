// Feather disable all

function BactaModelIsOpen()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        return __model != undefined;
    }
}