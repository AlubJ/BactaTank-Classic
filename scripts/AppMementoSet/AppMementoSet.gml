// Feather disable all

function AppMementoSet(_target, _setter, _values, _old, _select)
{
    if (_old != undefined)
    {
        _setter(_old);
    }
    
    if (!AppValuesChanged(_target, _values))
    {
        return undefined;
    }
    
    return AppMementoValues(_setter, _values, _select);
}