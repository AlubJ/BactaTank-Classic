// Feather disable all

function __CalicoMaterialIsBlended(_material)
{
    var _blend = _material.renderState & 0xF;
    return (_blend == 1 || _blend == 2 || _blend == 3);
}