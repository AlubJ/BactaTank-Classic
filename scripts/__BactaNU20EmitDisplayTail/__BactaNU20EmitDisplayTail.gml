// Feather disable all

/// @self BactaNU20
function __BactaNU20EmitDisplayTail(_model)
{
    var _identity = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
    
    var _k = array_length(__export.meshOrder) - 1;
    repeat (array_length(__export.meshOrder))
    {
        var _index = __export.meshOrder[_k];
        var _calls = __export.geomCalls[_index];
        
        if (_calls != undefined)
        {
            _calls.matrixItem.fields.next = __Ref(__EmitData("CDAT", "matrix", variable_clone(_identity), buffer_f32));
            _calls.call.fields.next = __Ref(__export.geometries[_index]);
        }
        
        _k--;
    }
    
    var _table = _system.__nu20HSpecialFields;
    var _layerObjects = __export.skeleton.layerObjects;
    
    __export.hspecials = [  ];
    
    var _i = 0;
    repeat (array_length(__export.instances))
    {
        var _instance = __export.instances[_i];
        var _fields = __BactaFieldsBlank(_table);
        
        _fields.displaySpecial = __Ref(__export.specials[_i]);
        
        var _hspecial = __Emit("CDAT", "hspecial", 0x0C, _table, _fields);
        var _ref = __Ref(_hspecial);
        var _slots = __export.layerSlots[_instance.layer];
        var _layer = _layerObjects[_instance.layer].fields;
        
        switch (_instance.slot)
        {
            case 0:
            {
                _slots.static.fields[@ _instance.bone] = _ref;
                break;
            }
            case 1:
            {
                _layer.skinned = _ref;
                break;
            }
            case 2:
            {
                _slots.staticBlend.fields[@ _instance.bone] = _ref;
                break;
            }
            case 3:
            {
                _layer.skinnedBlend = _ref;
                break;
            }
        }
        
        array_push(__export.hspecials, _hspecial);
        _i++;
    }
    
    var _poolCount = (array_length(_model.__bones) + 1) * array_length(_model.__layers) * 2 - array_length(__export.instances);
    var _garbage = _model.__nu20[$ "hspecialPoolGarbage"] ?? 0;
    
    repeat (max(_poolCount, 0))
    {
        var _fields = __BactaFieldsBlank(_table);
        _fields.scene = _garbage;
        
        __Emit("CDAT", "hspecialPool", 0x0C, _table, _fields);
    }
}