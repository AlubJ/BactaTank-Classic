// Feather disable all

function AppPreviewStep(_direction)
{
    static _system = __AppPreviewSystem();
    
    if (_system.__active == undefined)
    {
        return;
    }
    
    var _last = max(0, AppPreviewGetLength() - 1);
    var _frame = (_direction > 0) ? (floor(_system.__frame) + 1) : (ceil(_system.__frame) - 1);
    
    if (_frame > _last)
    {
        _frame = 0;
    }
    else if (_frame < 0)
    {
        _frame = _last;
    }
    
    _system.__playing = false;
    AppPreviewSetFrame(_frame);
}