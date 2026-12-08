// Feather disable all

function __AppPreviewTick()
{
    static _system = __AppPreviewSystem();
    
    if (BactaModelGetSerial() != _system.__serial)
    {
        _system.__serial = BactaModelGetSerial();
        AppPreviewClear();
    }
    
    if (_system.__playing && _system.__active != undefined)
    {
        var _span = max(1, AppPreviewGetLength() - 1);
        
        _system.__frame = (_system.__frame + _system.__fps * delta_time / 1000000) mod _span;
    }
    
    __AppPreviewApply();
}