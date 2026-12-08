// Feather disable all

function __BactaMeshEncodingMaterials(_model)
{
    var _meshCount = array_length(_model.__meshes);
    var _materialCount = array_length(_model.__materials);
    var _out = array_create(_meshCount, -1);
    var _formats = array_create(_meshCount, 0);
    var _textured = array_create(_meshCount, false);
    
    var _g = 0;
    repeat (array_length(_model.__gameModels))
    {
        var _entries = _model.__gameModels[_g].entries;
        
        var _e = 0;
        repeat (array_length(_entries))
        {
            var _entry = _entries[_e];
            
            if (_entry.mesh < 0 || _entry.mesh >= _meshCount)
            {
                __BactaFail($"Game model {_g} entry {_e} uses a non-existent mesh {_entry.mesh}.");
            }
            
            if (_entry.material < 0 || _entry.material >= _materialCount)
            {
                __BactaFail($"Game model {_g} entry {_e} uses non-existent material {_entry.material}.");
            }
            
            var _material = _model.__materials[_entry.material];
            var _format = _material.GetVertexFormat();
            var _hasTexture = (_material.textureIndex != -1);
            
            if (_out[_entry.mesh] == -1)
            {
                _out[_entry.mesh] = _entry.material;
                _formats[_entry.mesh] = _format;
                _textured[_entry.mesh] = _hasTexture;
            }
            else if (_formats[_entry.mesh] != _format || _textured[_entry.mesh] != _hasTexture)
            {
                __BactaFail($"Mesh {_entry.mesh} is used with materials {_out[_entry.mesh]} and {_entry.material} which have mismatched vertex formats.");
            }
            
            _e++;
        }
        
        _g++;
    }
    
    return _out;
}