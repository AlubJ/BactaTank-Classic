// Feather disable all

function CalicoTextureGetCubeHandle(_texture)
{
    static _system = __CalicoSystem();
    
    if (_texture == undefined || !_texture.cubemap)
    {
        return _system.__blackCubeTexture;
    }
    
    CalicoTextureSync(_texture);
    
    return (_texture.__gpu != undefined) ? _texture.__gpu.texture : _system.__blackCubeTexture;
}