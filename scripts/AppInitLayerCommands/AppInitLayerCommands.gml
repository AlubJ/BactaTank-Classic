function AppInitLayerCommands()
{
    static _options = { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false };
    
    CmdrCommandAdd("layer.add", function (_layer, _index = -1)
    {
        var _model = BactaModelGet();
        var _at = (_index < 0) ? _model.GetLayerCount() : _index;
        
        return AppMementoList(method(_model, _model.RemoveLayer), method(_model, _model.RestoreLayer), _at, _layer, "model:layer:", "");
    }, _options);
    
    CmdrCommandAdd("layer.new", function ()
    {
        CmdrCommandRun("layer.add", [ new BactaLayer() ]);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("layer.remove", function (_index)
    {
        var _model = BactaModelGet();
        var _indices = is_array(_index) ? _index : [ _index ];
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            if (_model.GetLayer(_indices[_i]) == undefined)
            {
                return undefined;
            }
            
            _i++;
        }
        
        return AppMementoListMany(method(_model, _model.RemoveLayer), method(_model, _model.RestoreLayer), _indices, "model:layer:", AppSelectionNeighbour("layer"), function (_layer)
        {
            _layer.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("layer.move", function (_from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetLayer(_from) == undefined || _model.GetLayer(_to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method({ model: _model }, function (_from, _to)
        {
            model.MoveLayer(_from, _to);
        }), _from, _to, "model:layer:");
    }, _options);
    
    CmdrCommandAdd("layer.set", function (_index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _layer = _model.GetLayer(_index);
        
        if (_layer == undefined)
        {
            return undefined;
        }
        
        if (_old != undefined)
        {
            _model.SetLayerValues(_index, _old);
        }
        
        if (!AppValuesChanged(_layer, _values))
        {
            return undefined;
        }
        
        return AppMementoValues(method({ model: _model, index: _index }, function (_values)
        {
            return model.SetLayerValues(index, _values);
        }), _values, $"model:layer:{_index}");
    }, _options);
    
    CmdrCommandAdd("layer.placement.add", function (_layer, _placement, _at = -1)
    {
        var _model = BactaModelGet();
        
        if (_model.GetLayer(_layer) == undefined)
        {
            return undefined;
        }
        
        return AppMementoList(
            method({ model: _model, layer: _layer }, function (_i)
            {
                return model.RemovePlacement(layer, _i);
            }),
            method({ model: _model, layer: _layer }, function (_record)
            {
                return model.RestorePlacement(layer, _record);
            }),
            (_at < 0) ? _model.GetPlacementCount(_layer) : _at, _placement, $"model:layer:{_layer}", $"model:layer:{_layer}"
        );
    }, _options);
    
    CmdrCommandAdd("layer.placement.remove", function (_layer, _index)
    {
        var _model = BactaModelGet();
        
        if (_model.GetPlacement(_layer, _index) == undefined)
        {
            return undefined;
        }
        
        return AppMementoList(
            method({ model: _model, layer: _layer }, function (_i)
            {
                return model.RemovePlacement(layer, _i);
            }),
            method({ model: _model, layer: _layer }, function (_record)
            {
                return model.RestorePlacement(layer, _record);
            }),
            _index, undefined, $"model:layer:{_layer}", $"model:layer:{_layer}"
        );
    }, _options);
    
    CmdrCommandAdd("layer.placement.set", function (_layer, _index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _placement = _model.GetPlacement(_layer, _index);
        
        if (_placement == undefined)
        {
            return undefined;
        }
        
        if (_old != undefined)
        {
            _model.SetPlacementValues(_layer, _index, _old);
        }
        
        if (!AppValuesChanged(_placement, _values))
        {
            return undefined;
        }
        
        return AppMementoValues(method({ model: _model, layer: _layer, index: _index }, function (_values)
        {
            return model.SetPlacementValues(layer, index, _values);
        }), _values, $"model:layer:{_layer}");
    }, _options);
    
    CmdrCommandAdd("layer.placement.move", function (_layer, _from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetPlacement(_layer, _from) == undefined || _model.GetPlacement(_layer, _to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method({ model: _model, layer: _layer }, function (_from, _to)
        {
            model.MovePlacement(layer, _from, _to);
        }), _from, _to, $"model:layer:{_layer}", false);
    }, _options);
}