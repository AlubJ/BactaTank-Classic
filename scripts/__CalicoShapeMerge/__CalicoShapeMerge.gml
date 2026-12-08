// Feather disable all

function __CalicoShapeMerge(_mesh)
{
    static _system = __CalicoSystem();
    
    _mesh.__shapeDeltas = undefined;
    
    var _shapes = _mesh.dynamicBuffers;
    var _weights = _system.__shapeWeights;
    var _count = min(array_length(_shapes), array_length(_weights));
    
    if (_count == 0)
    {
        return;
    }
    
    var _vertexCount = _mesh.vertexCount;
    
    if (_vertexCount > CALICO_SHAPE_VERTEX_LIMIT)
    {
        __CalicoTrace($"A mesh with {_vertexCount} vertices is over the {CALICO_SHAPE_VERTEX_LIMIT} vertex shape preview limit.");
        return;
    }
    
    var _deltas = undefined;
    
    var _s = 0;
    repeat (_count)
    {
        var _weight = _weights[_s];
        var _delta = _shapes[_s];
        
        if (_weight != 0 && array_length(_delta) >= _vertexCount * 3)
        {
            if (_deltas == undefined)
            {
                _deltas = array_create(CALICO_SHAPE_VERTEX_LIMIT * 4, 0);
            }
            
            var _v = 0;
            repeat (_vertexCount)
            {
                var _in = _v * 3;
                var _out = _v * 4;
                
                _deltas[_out] += _delta[_in] * _weight;
                _deltas[_out + 1] += _delta[_in + 1] * _weight;
                _deltas[_out + 2] += _delta[_in + 2] * _weight;
                
                _v++;
            }
        }
        
        _s++;
    }
    
    _mesh.__shapeDeltas = _deltas;
}