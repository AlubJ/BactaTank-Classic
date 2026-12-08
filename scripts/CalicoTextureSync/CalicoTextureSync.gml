// Feather disable all

function CalicoTextureSync(_texture)
{
    if (!_texture.__gpuDirty)
    {
        return false;
    }
    
    CalicoTextureUpload(_texture);
    return true;
}