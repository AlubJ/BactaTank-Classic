// Feather disable all

function BactaModelValidateVersion(_model, _version)
{
    var _issues = [  ];
    
    if (_version >= BACTA_NU20_FORMAT_2)
    {
        return _issues;
    }
    
    var _i = 0;
    repeat (_model.GetMeshCount())
    {
        var _mesh = _model.GetMesh(_i);
        var _target = $"model:mesh:{_i}";
        var _triangles = _mesh.GetTriangleCount();
        
        if (_triangles > 65535)
        {
            __BactaIssueAdd(_issues, BACTA_ISSUE_ERROR, _target, $"Mesh {_i} has {_triangles} triangles. Version 1 only allows up to 65535 per mesh.");
        }
        
        if (_mesh.GetShapeCount() > 0)
        {
            __BactaIssueAdd(_issues, BACTA_ISSUE_NOTE, _target, $"Mesh {_i} has {_mesh.GetShapeCount()} dynamic buffers. Version 1 doesn't support them so they will not be exported.");
        }
        
        _i++;
    }
    
    return _issues;
}