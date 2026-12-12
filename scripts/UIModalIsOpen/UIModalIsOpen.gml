// Feather disable all

function UIModalIsOpen(_uid = undefined)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (_uid == undefined)
        {
            return __modalOpen || array_length(__modalQueue) > 0;
        }
        
        var _i = 0;
        repeat (array_length(__modalStack))
        {
            if (__modalStack[_i].uid == _uid)
            {
                return true;
            }
            
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__modalQueue))
        {
            if (__modalQueue[_i].uid == _uid)
            {
                return true;
            }
            
            _i++;
        }
        
        return false;
    }
}