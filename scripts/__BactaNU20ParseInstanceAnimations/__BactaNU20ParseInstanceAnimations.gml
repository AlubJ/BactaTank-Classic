// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseInstanceAnimations()
{
    var _count = __registry.root.instanceAnimationCount;
    
    __ParseStructArray("instanceAnimation", __registry.root.instanceAnimations, _count, 0x60, _system.__nu20InstanceAnimationFields);
    __ParseStructArray("instanceAnimationMatrix", __registry.root.instanceAnimationMatrices, _count, 0x40, _system.__nu20MatrixFields);
}