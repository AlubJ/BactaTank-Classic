// Feather disable all

function CalicoShapeWeightsGet(_count)
{
    static _system = __CalicoSystem();
    
    var _weights = array_create(_count, 0);
    array_copy(_weights, 0, _system.__shapeWeights, 0, min(_count, array_length(_system.__shapeWeights)));
    
    return _weights;
}