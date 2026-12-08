// Feather disable all

function BactaModelMarkSaved(_path, _version)
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        if (__model == undefined)
        {
            return;
        }
        
        __modelPath = _path;
        __modelSavedRevision = __modelRevision;
        __model.__version = _version;
    }
}