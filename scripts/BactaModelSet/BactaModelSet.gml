// Feather disable all

function BactaModelSet(_model, _path = "")
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        if (__model != undefined && __model != _model)
        {
            CmdrHistoryClear();
            __model.Destroy();
        }
        
        __model = _model;
        __modelPath = _path;
        __modelSerial++;
        __modelSavedRevision = __modelRevision;
    }
}