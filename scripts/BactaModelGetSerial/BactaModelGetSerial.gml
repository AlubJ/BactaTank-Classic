// Feather disable all

function BactaModelGetSerial()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        return __modelSerial;
    }
}