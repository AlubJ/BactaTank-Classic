function AppInitGameModelCommands()
{
    static _options = { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false };
    
    CmdrCommandAdd("gameModel.add", function (_gameModel, _index = -1)
    {
        var _model = BactaModelGet();
        var _at = (_index < 0) ? _model.GetGameModelCount() : _index;
        
        return AppMementoList(method(_model, _model.RemoveGameModel), method(_model, _model.RestoreGameModel), _at, _gameModel, "model:gameModel:", "");
    }, _options);
    
    CmdrCommandAdd("gameModel.new", function ()
    {
        CmdrCommandRun("gameModel.add", [ new BactaGameModel($"Game Model {BactaModelGet().GetGameModelCount()}") ]);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("gameModel.duplicate", function (_index)
    {
        var _source = BactaModelGet().GetGameModel(_index);
        
        if (_source == undefined)
        {
            return undefined;
        }
        
        var _copy = _source.Clone();
        _copy.name += " Copy";
        
        CmdrCommandRun("gameModel.add", [ _copy, _index + 1 ]);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("gameModel.remove", function (_index)
    {
        var _model = BactaModelGet();
        var _indices = is_array(_index) ? _index : [ _index ];
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            if (_model.GetGameModel(_indices[_i]) == undefined)
            {
                return undefined;
            }
            
            _i++;
        }
        
        return AppMementoListMany(method(_model, _model.RemoveGameModel), method(_model, _model.RestoreGameModel), _indices, "model:gameModel:", AppSelectionNeighbour("gameModel"), function (_gameModel)
        {
            _gameModel.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("gameModel.move", function (_from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetGameModel(_from) == undefined || _model.GetGameModel(_to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method({ model: _model }, function (_from, _to)
        {
            model.MoveGameModel(_from, _to);
        }), _from, _to, "model:gameModel:");
    }, _options);
    
    CmdrCommandAdd("gameModel.set", function (_index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _gameModel = _model.GetGameModel(_index);
        
        if (_gameModel == undefined)
        {
            return undefined;
        }
        
        return AppMementoSet(_gameModel, method({ model: _model, index: _index }, function (_values)
        {
            return model.SetGameModelValues(index, _values);
        }), _values, _old, $"model:gameModel:{_index}");
    }, _options);
    
    CmdrCommandAdd("gameModel.entry.add", function (_index, _entry, _at = -1)
    {
        var _model = BactaModelGet();
        
        if (_model.GetGameModel(_index) == undefined)
        {
            return undefined;
        }
        
        return AppMementoList(
            method({ model: _model, index: _index }, function (_i)
            {
                return model.RemoveGameModelEntry(index, _i);
            }),
            method({ model: _model, index: _index }, function (_record)
            {
                return model.RestoreGameModelEntry(index, _record);
            }),
            (_at < 0) ? _model.GetGameModelEntryCount(_index) : _at, _entry, $"model:gameModel:{_index}", $"model:gameModel:{_index}"
        );
    }, _options);
    
    CmdrCommandAdd("gameModel.entry.remove", function (_index, _entry)
    {
        var _model = BactaModelGet();
        
        if (_model.GetGameModelEntry(_index, _entry) == undefined)
        {
            return undefined;
        }
        
        return AppMementoList(
            method({ model: _model, index: _index }, function (_i)
            {
                return model.RemoveGameModelEntry(index, _i);
            }),
            method({ model: _model, index: _index }, function (_record)
            {
                return model.RestoreGameModelEntry(index, _record);
            }),
            _entry, undefined, $"model:gameModel:{_index}", $"model:gameModel:{_index}"
        );
    }, _options);
    
    CmdrCommandAdd("gameModel.entry.move", function (_index, _from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetGameModelEntry(_index, _from) == undefined || _model.GetGameModelEntry(_index, _to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method({ model: _model, index: _index }, function (_from, _to)
        {
            model.MoveGameModelEntry(index, _from, _to);
        }), _from, _to, $"model:gameModel:{_index}", false);
    }, _options);
    
    CmdrCommandAdd("gameModel.entry.set", function (_index, _entry, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _value = _model.GetGameModelEntry(_index, _entry);
        
        if (_value == undefined)
        {
            return undefined;
        }
        
        if (_old != undefined)
        {
            _model.SetGameModelEntryValues(_index, _entry, _old);
        }
        
        if (!AppValuesChanged(_value, _values))
        {
            return undefined;
        }
        
        return AppMementoValues(method({ model: _model, index: _index, entry: _entry }, function (_values)
        {
            return model.SetGameModelEntryValues(index, entry, _values);
        }), _values, $"model:gameModel:{_index}");
    }, _options);
}