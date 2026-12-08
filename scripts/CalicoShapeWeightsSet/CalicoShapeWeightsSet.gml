// Feather disable all

function CalicoShapeWeightsSet(_model, _weights)
{
    static _system = __CalicoSystem();
    
    if (array_equals(_system.__shapeWeights, _weights))
    {
        return;
    }
    
    _system.__shapeWeights = variable_clone(_weights);
    _system.__shapeRevision++;
    
    if (_model == undefined)
    {
        return;
    }
    
    var _i = 0;
    repeat (_model.GetMeshCount())
    {
        var _mesh = _model.GetMesh(_i);
        
        if (array_length(_mesh.dynamicBuffers) > 0)
        {
            __CalicoShapeMerge(_mesh);
        }
        
        _i++;
    }
}