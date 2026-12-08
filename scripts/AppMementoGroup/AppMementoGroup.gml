// Feather disable all

function AppMementoGroup(_mementos)
{
    var _count = array_length(_mementos);
    
    if (_count == 0)
    {
        return undefined;
    }
    
    if (_count == 1)
    {
        return _mementos[0];
    }
    
    return {
        mementos: _mementos,
        applied: true,
        swap: function ()
        {
            var _count = array_length(mementos);
            var _i = 0;
            
            if (applied)
            {
                _i = _count - 1;
                repeat (_count)
                {
                    mementos[_i].swap();
                    _i--;
                }
            }
            else
            {
                repeat (_count)
                {
                    mementos[_i].swap();
                    _i++;
                }
            }
            
            applied = !applied;
        },
        destroy: function ()
        {
            var _i = 0;
            repeat (array_length(mementos))
            {
                if (is_callable(mementos[_i][$ "destroy"]))
                {
                    mementos[_i].destroy();
                }
                
                _i++;
            }
        },
    };
}