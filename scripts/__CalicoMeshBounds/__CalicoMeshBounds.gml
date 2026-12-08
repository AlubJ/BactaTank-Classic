// Feather disable all

/// @ignore
function __CalicoMeshBounds(_mesh)
{
    var _revision = _mesh[$ "__gpuRevision"] ?? 0;
    var _cache = _mesh[$ "__calicoBounds"];
    
    if (_cache != undefined && _cache.revision == _revision)
    {
        return _cache;
    }
    
    var _positions = _mesh.vertices[$ "position"] ?? [  ];
    var _min = [ infinity, infinity, infinity ];
    var _max = [ -infinity, -infinity, -infinity ];
    
    var _v = 0;
    repeat (array_length(_positions) div 3)
    {
        var _x = _positions[_v * 3];
        var _y = _positions[_v * 3 + 1];
        var _z = _positions[_v * 3 + 2];
        
        _min[0] = min(_min[0], _x);
        _min[1] = min(_min[1], _y);
        _min[2] = min(_min[2], _z);
        _max[0] = max(_max[0], _x);
        _max[1] = max(_max[1], _y);
        _max[2] = max(_max[2], _z);
        
        _v++;
    }
    
    if (_min[0] > _max[0])
    {
        _min = [ 0, 0, 0 ];
        _max = [ 0, 0, 0 ];
    }
    
    _cache = {
        revision: _revision,
        center: [ (_min[0] + _max[0]) * 0.5, (_min[1] + _max[1]) * 0.5, (_min[2] + _max[2]) * 0.5 ],
        extent: [ (_max[0] - _min[0]) * 0.5, (_max[1] - _min[1]) * 0.5, (_max[2] - _min[2]) * 0.5 ],
    };
    
    _mesh.__calicoBounds = _cache;
    
    return _cache;
}