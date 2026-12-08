// Feather disable all

function BactaModelValidate(_model)
{
    var _issues = [  ];
    var _meshes = _model.__meshes;
    var _materials = _model.__materials;
    var _gameModels = _model.__gameModels;
    var _layers = _model.__layers;
    var _meshCount = array_length(_meshes);
    var _materialCount = array_length(_materials);
    var _boneCount = array_length(_model.__bones);
    var _gameModelCount = array_length(_gameModels);
    
    var _summaries = array_create(_gameModelCount, undefined);
    var _meshMaterial = array_create(_meshCount, -1);
    var _meshFormat = array_create(_meshCount, 0);
    var _meshTextured = array_create(_meshCount, false);
    var _meshConflict = array_create(_meshCount, false);
    
    var _g = 0;
    repeat (_gameModelCount)
    {
        var _gameModel = _gameModels[_g];
        var _target = $"model:gameModel:{_g}";
        var _name = (_gameModel.name != "") ? _gameModel.name : $"Game Model {_g}";
        var _entries = _gameModel.entries;
        var _summary = { skinned: 0, unskinned: 0, shapes: 0, plain: 0 };
        
        if (array_length(_entries) == 0)
        {
            __BactaIssueAdd(_issues, BACTA_ISSUE_NOTE, _target, $"Game model {_name} has no entries and won't be exported.");
        }
        
        var _e = 0;
        repeat (array_length(_entries))
        {
            var _entry = _entries[_e];
            
            if (_entry.mesh < 0 || _entry.mesh >= _meshCount)
            {
                __BactaIssueAdd(_issues, BACTA_ISSUE_ERROR, _target, $"Game model {_name}: entry {_e} uses a non-existent mesh {_entry.mesh}.");
            }
            else if (_entry.material < 0 || _entry.material >= _materialCount)
            {
                __BactaIssueAdd(_issues, BACTA_ISSUE_ERROR, _target, $"Game model {_name}: entry {_e} uses a non-existent material {_entry.material}.");
            }
            else
            {
                var _material = _materials[_entry.material];
                
                if ((_material.vertexAttributes & BACTA_VERTEX_BLEND_INDICES) != 0)
                {
                    _summary.skinned++;
                }
                else
                {
                    _summary.unskinned++;
                }
                
                if (array_length(_meshes[_entry.mesh].dynamicBuffers) > 0)
                {
                    _summary.shapes++;
                }
                else
                {
                    _summary.plain++;
                }
                
                var _format = _material.GetVertexFormat();
                var _textured = (_material.textureIndex != -1);
                
                if (_meshMaterial[_entry.mesh] == -1)
                {
                    _meshMaterial[_entry.mesh] = _entry.material;
                    _meshFormat[_entry.mesh] = _format;
                    _meshTextured[_entry.mesh] = _textured;
                }
                else if (!_meshConflict[_entry.mesh] && (_meshFormat[_entry.mesh] != _format || _meshTextured[_entry.mesh] != _textured))
                {
                    _meshConflict[_entry.mesh] = true;
                    __BactaIssueAdd(_issues, BACTA_ISSUE_ERROR, $"model:mesh:{_entry.mesh}", $"Mesh {_entry.mesh} is used with materials {_meshMaterial[_entry.mesh]} and {_entry.material} which use different vertex formats. Game models that use the same meshes must have the same vertex format.");
                }
                
                if (array_length(_meshes[_entry.mesh].dynamicBuffers) > 0)
                {
                    _summary.shapes++;
                    
                    if ((_material.vertexAttributes & BACTA_VERTEX_MORPHS) == 0)
                    {
                        __BactaIssueAdd(_issues, BACTA_ISSUE_PROBLEM, $"model:material:{_entry.material}", $"Mesh {_entry.mesh} has blend shapes but material {_entry.material}'s vertex format doesn't have Morphs enabled.");
                    }
                }
            }
            
            _e++;
        }
        
        if (_summary.skinned > 0 && _summary.unskinned > 0)
        {
            __BactaIssueAdd(_issues, BACTA_ISSUE_PROBLEM, _target, $"{_name} mixes skinned and unskinned meshes ({_summary.skinned} skinned, {_summary.unskinned} not).");
        }
        
        if (_summary.shapes > 0 && _summary.plain > 0)
        {
            __BactaIssueAdd(_issues, BACTA_ISSUE_NOTE, _target, $"{_name} mixes blend shape meshes with normal meshes, all meshes will be assigned to the blend slot.");
        }
        
        _summaries[_g] = _summary;
        _g++;
    }
    
    // Layers and placements
    var _placed = array_create(_gameModelCount, false);
    var _meshPlaced = array_create(_meshCount, false);
    
    var _l = 0;
    repeat (array_length(_layers))
    {
        var _layer = _layers[_l];
        var _target = $"model:layer:{_l}";
        var _layerName = (_layer.name != "") ? _layer.name : $"Layer {_l}";
        var _placements = _layer.placements;
        var _slots = {  };
        
        var _p = 0;
        repeat (array_length(_placements))
        {
            var _placement = _placements[_p];
            
            if (_placement.model < 0 || _placement.model >= _gameModelCount)
            {
                __BactaIssueAdd(_issues, BACTA_ISSUE_ERROR, _target, $"{_layerName}, placement {_p} uses a non-existent game model {_placement.model}.");
            }
            else
            {
                var _gameModel = _gameModels[_placement.model];
                var _summary = _summaries[_placement.model];
                var _name = (_gameModel.name != "") ? _gameModel.name : $"Game Model {_placement.model}";
                var _subject = $"{_layerName}, placement {_p} ({_name})";
                
                _placed[_placement.model] = true;
                
                var _e = 0;
                repeat (array_length(_gameModel.entries))
                {
                    var _mesh = _gameModel.entries[_e].mesh;
                    
                    if (_mesh >= 0 && _mesh < _meshCount)
                    {
                        _meshPlaced[_mesh] = true;
                    }
                    
                    _e++;
                }
                
                if (!_placement.skinned && (_placement.bone < 0 || _placement.bone >= _boneCount))
                {
                    __BactaIssueAdd(_issues, BACTA_ISSUE_ERROR, _target, $"{_subject} is static but isn't attached to a bone.");
                }
                
                if (_placement.skinned && _summary.skinned == 0 && _summary.unskinned > 0)
                {
                    __BactaIssueAdd(_issues, BACTA_ISSUE_PROBLEM, _target, $"{_subject} is skinned but its game model has no skinned meshes.");
                }
                
                if (!_placement.skinned && _summary.skinned > 0)
                {
                    __BactaIssueAdd(_issues, BACTA_ISSUE_PROBLEM, _target, $"{_subject} is static but its game model has skinned meshes.");
                }
                
                var _key = $"{_placement.GetSlot(_model)}:{_placement.skinned ? -1 : _placement.bone}";
                var _first = _slots[$ _key];
                
                if (_first == undefined)
                {
                    _slots[$ _key] = { index: _p, flags: _placement.flags };
                }
                else
                {
                    __BactaIssueAdd(_issues, BACTA_ISSUE_NOTE, _target, $"{_subject} shares a slot with placement {_first.index}. They'll be merged into one game model on export.");
                    
                    if (_first.flags != _placement.flags)
                    {
                        __BactaIssueAdd(_issues, BACTA_ISSUE_NOTE, _target, $"{_subject} has different visibility flags to placement {_first.index}.");
                    }
                }
            }
            
            _p++;
        }
        
        _l++;
    }
    
    _g = 0;
    repeat (_gameModelCount)
    {
        if (!_placed[_g])
        {
            var _name = (_gameModels[_g].name != "") ? _gameModels[_g].name : $"Game Model {_g}";
            __BactaIssueAdd(_issues, BACTA_ISSUE_NOTE, $"model:gameModel:{_g}", $"{_name} isn't placed on any layer and will not be exported.");
        }
        
        _g++;
    }
    
    var _m = 0;
    repeat (_meshCount)
    {
        if (!_meshPlaced[_m])
        {
            __BactaIssueAdd(_issues, BACTA_ISSUE_NOTE, $"model:mesh:{_m}", $"Mesh {_m} isn't used by any placed game model and will not be exported.");
        }
        
        _m++;
    }
    
    return _issues;
}