// Feather disable all

function BactaShapeAnimationLoad(_path)
{
    var _buffer = buffer_load(_path);
    
    if (_buffer == -1)
    {
        __BactaFail($"Couldn't read {filename_name(_path)}.");
    }
    
    var _animation = undefined;
    
    try
    {
        _animation = __BactaShapeAnimationRead(_buffer);
    }
    catch (_e)
    {
        buffer_delete(_buffer);
        throw _e;
    }
    
    buffer_delete(_buffer);
    
    _animation.name = filename_change_ext(filename_name(_path), "");
    
    return _animation;
}