// Feather disable all

function CalicoInterfaceTexture() : CalicoInterface() constructor
{
    static _system = __CalicoSystem();
    static _allChannels = [ true, true, true, true ];
    
    __Compile(StashFileGet("shader.texture"), "CalicoTexture");
    
    __format = _system.__quadFormat;
    
    GXShaderSetUniform(__shader, "dCheckerSize", 8);
    GXShaderSetUniform(__shader, "dCheckerLight", [0.42, 0.42, 0.42, 1]);
    GXShaderSetUniform(__shader, "dCheckerDark", [0.30, 0.30, 0.30, 1]);
    
    static SetFrame = function(_frame)
    {
        
    }
    
    static DrawItem2D = function(_item, _targetWidth, _targetHeight)
    {
        var _texture = _item.texture;
        var _handle = CalicoTextureGetHandle(_texture);
        var _cubeHandle = CalicoTextureGetCubeHandle(_texture);
        
        var _width = max(1, (_texture.width > 0) ? _texture.width : GXTextureGetWidth(_handle));
        var _height = max(1, (_texture.height > 0) ? _texture.height : GXTextureGetHeight(_handle));
        var _mode = 0;
        
        if (_texture.cubemap)
        {
            if ((_item[$ "cubeView"] ?? CALICO_CUBE_VIEW_CROSS) == CALICO_CUBE_VIEW_PANORAMA)
            {
                _mode = 2;
                _height = _width * 2;
                _width *= 4;
            }
            else
            {
                _mode = 1;
                _height = _width * 3;
                _width *= 4;
            }
        }
        
        var _zoom = _item[$ "zoom"] ?? 1;
        var _pan = _item[$ "pan"] ?? [ 0, 0 ];
        
        var _scale = min(_targetWidth / _width, _targetHeight / _height) * _zoom;
        var _drawWidth = _width * _scale;
        var _drawHeight = _height * _scale;
        
        GXShaderSetUniform(__shader, "dRect", [(_targetWidth - _drawWidth) * 0.5 + _pan[0], (_targetHeight - _drawHeight) * 0.5 + _pan[1], _drawWidth, _drawHeight]);
        GXShaderSetUniform(__shader, "dTargetSize", [_targetWidth, _targetHeight]);
        GXShaderSetUniform(__shader, "dChannels", _item[$ "channels"] ?? _allChannels);
        GXShaderSetUniform(__shader, "dMode", _mode);
        GXShaderSetTexture(__shader, "tPreviewTexture", _handle);
        GXShaderSetTexture(__shader, "tPreviewCube", _cubeHandle);
        GXShaderSetSampler(__shader, "sPreviewSampler", (_scale > 1) ? GX_SAMPLER_POINT_CLAMP : GX_SAMPLER_LINEAR_CLAMP);
        
        GXDraw(__shader, __format, _system.__quad, GX_PRIMITIVE_TRIANGLE_STRIP);
    }
    
    static Destroy = __Destroy;
}