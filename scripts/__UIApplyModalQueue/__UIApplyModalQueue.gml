// Feather disable all

function __UIApplyModalQueue()
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (array_length(__modalQueue) == 0)
        {
            return;
        }
        
        var _i = 0;
        repeat(array_length(__modalQueue))
        {
            var _entry = __modalQueue[_i];
            var _alreadyOpen = false;
            
            var _j = 0;
            repeat (array_length(__modalStack))
            {
                if (__modalStack[_j].uid == _entry.uid)
                {
                    _alreadyOpen = true;
                    _j++;
                    break;
                }
                _j++;
            }
            
            if (_alreadyOpen)
            {
                __UIWarn($"Modal `{_entry.uid}` is already open.");
                _i++;
                continue;
            }
            
            array_push(__modalStack, _entry);
            
            _i++;
        }
        
        __modalQueue = [  ];
    }
}