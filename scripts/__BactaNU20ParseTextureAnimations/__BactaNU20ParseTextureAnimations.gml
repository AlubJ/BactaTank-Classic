// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseTextureAnimations()
{
    var _animations = __ParseStructArray("textureAnimation", __registry.root.textureAnimations, __registry.root.textureAnimationCount, 0x20, _system.__nu20TextureAnimationFields);
    var _idCount = 0;
    
    var _i = 0;
    repeat (array_length(_animations))
    {
        var _animation = _animations[_i];
        _idCount = max(_idCount, _animation.idIndex + _animation.idCount);
        
        _i++;
    }
    
    __RegisterData("textureAnimationIds", __registry.root.textureAnimationIds, _idCount * 2);
}