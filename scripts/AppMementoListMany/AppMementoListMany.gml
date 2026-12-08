// Feather disable all

function AppMementoListMany(_remove, _restore, _indices, _selectPresent, _selectAbsent, _release = undefined)
{
    var _sorted = variable_clone(_indices);
    array_sort(_sorted, false);
    
    var _mementos = [  ];
    
    var _i = 0;
    repeat (array_length(_sorted))
    {
        array_push(_mementos, AppMementoList(_remove, _restore, _sorted[_i], undefined, _selectPresent, _selectAbsent, _release));
        _i++;
    }
    
    return AppMementoGroup(_mementos);
}