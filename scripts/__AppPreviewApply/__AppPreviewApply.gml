// Feather disable all

function __AppPreviewApply()
{
    static _system = __AppPreviewSystem();
    
    var _model = BactaModelGet();
    
    if (_model == undefined)
    {
        return;
    }
    
    var _entry = _system.__stopped ? undefined : _system.__active;
    
    if (_entry == _system.__appliedEntry && _system.__frame == _system.__appliedFrame)
    {
        return;
    }
    
    _system.__appliedEntry = _entry;
    _system.__appliedFrame = _system.__frame;
    
    __AppPreviewShow(_model, _entry, _system.__frame);
}