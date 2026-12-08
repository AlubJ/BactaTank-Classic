// Feather disable all

function __BactaNU20BuildInstances(_model)
{
    var _gameModels = _model.__gameModels;
    var _boneCount = array_length(_model.__bones);
    var _out = [  ];
    var _placed = 0;
    var _consumed = 0;
    
    var _l = 0;
    repeat (array_length(_model.__layers))
    {
        var _placements = _model.__layers[_l].placements;
        _placed += array_length(_placements);
        
        var _slot = 0;
        repeat (4)
        {
            var _perBone = (_slot == BACTA_GAME_MODEL_STATIC || _slot == BACTA_GAME_MODEL_STATIC_BLEND);
            var _bone = _perBone ? 0 : -1;
            
            repeat (_perBone ? _boneCount : 1)
            {
                var _instance = undefined;
                
                var _p = 0;
                repeat (array_length(_placements))
                {
                    var _placement = _placements[_p];
                    
                    if (_placement.GetSlot(_model) == _slot && (!_perBone || _placement.bone == _bone))
                    {
                        _consumed++;
                        
                        if (_placement.model < 0 || _placement.model >= array_length(_gameModels))
                        {
                            __BactaFail($"Layer {_l} placement {_p} uses a non-existent game model {_placement.model}.");
                        }
                        
                        var _entries = _gameModels[_placement.model].entries;
                        
                        if (array_length(_entries) > 0)
                        {
                            if (_instance == undefined)
                            {
                                _instance = {
                                    layer: _l,
                                    slot: _slot,
                                    bone: _bone,
                                    entries: [  ],
                                    meshes: [  ],
                                    flags: _placement.flags
                                };
                                
                                array_push(_out, _instance);
                            }
                            
                            var _e = 0;
                            repeat (array_length(_entries))
                            {
                                array_push(_instance.entries, _entries[_e]);
                                array_push(_instance.meshes, _entries[_e].mesh);
                                _e++;
                            }
                        }
                    }
                    
                    _p++;
                }
                
                _bone++;
            }
            
            _slot++;
        }
        
        _l++;
    }
    
    if (_consumed < _placed)
    {
        __BactaFail($"{_placed - _consumed} static placement(s) are attached to bones outside of the bone count.");
    }
    
    return _out;
}