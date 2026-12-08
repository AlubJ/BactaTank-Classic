// Feather disable all

function CalicoTextureUpload(_texture)
{
    CalicoRelease(_texture);
    _texture.__gpuDirty = false;
    
    if (_texture.data == undefined || !buffer_exists(_texture.data))
    {
        return;
    }
    
    var _handle = CalicoTextureCreateFromDDS(_texture, _texture.data);
    
    if (_handle == -1)
    {
        CalicoRelease(_texture);
        return;
    }
    
    _texture.__gpu.texture = _handle;
}