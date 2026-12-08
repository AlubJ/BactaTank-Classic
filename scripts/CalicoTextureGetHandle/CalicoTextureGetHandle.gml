// Feather disable all

function CalicoTextureGetHandle(_texture, _black = false)
{
    static _system = __CalicoSystem();
    
    var _fallback = _black ? _system.__blackTexture : _system.__whiteTexture;
    
    if (_texture == undefined || _texture.cubemap)
    {
        return _fallback;
    }
    
    CalicoTextureSync(_texture);
    
    return (_texture.__gpu != undefined) ? _texture.__gpu.texture : _fallback;
}