// Feather disable all
__GXSystem();

function __GXSystem()
{
    static _system = undefined;
    if (_system != undefined) return _system;
    
    _system = {  };
    with (_system)
    {
        __initialized = false;
        __externals = {  };
        
        __GXTrace($"Welcome to GX by Alun Jones. This is version {GX_VERSION} {GX_DATE}");
    }
    
    GXInit();
    
    return _system;
}