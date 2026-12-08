// Feather disable all

function BactaModelGetVersion()
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        if (__model == undefined)
        {
            __BactaTrace($"Model is not open.");
            return -1;
        }
        
        return __model.GetVersion();
    }
}