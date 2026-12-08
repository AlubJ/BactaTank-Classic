// Feather disable all

function AppMementoValues(_setter, _values, _select)
{
    var _memento = {
        setter: _setter,
        values: variable_clone(_values),
        select: _select,
        swap: function ()
        {
            values = setter(values);
            AppSelectionSet(__AppSelectionResolve(select));
        },
    };
    
    _memento.swap();
    return _memento;
}