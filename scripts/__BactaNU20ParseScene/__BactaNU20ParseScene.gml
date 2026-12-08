// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseScene()
{
    __RegisterData("instanceIds", __registry.root.instanceIds, __registry.root.instanceIdCount * 2);
    
    __ParseSplines();
    __ParseInstanceAnimations();
    __ParseAnimations();
    __ParseTextureAnimations();
    __ParsePortals();
    __ParseAnimationEndFrames();
}