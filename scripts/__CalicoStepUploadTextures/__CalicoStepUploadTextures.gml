// Feather disable all

function __CalicoStepUploadTextures()
{
    var _model = getModel();
    
    if (_model == undefined)
    {
        return false;
    }
    
    var _count = _model.GetTextureCount();
    var _start = get_timer();
    
    repeat (_count - cursor)
    {
        CalicoTextureUpload(_model.GetTexture(cursor));
        cursor++;
        
        if ((get_timer() - _start) > CALICO_UPLOAD_BUDGET_MS * 1000)
        {
            break;
        }
    }
    
    if (cursor < _count)
    {
        return cursor / _count;
    }
    
    cursor = 0;
    return true;
}