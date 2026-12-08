// Feather disable all

function CmdrHistoryGoto(_position)
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        if (__task != undefined)
        {
            return false;
        }
        
        _position = clamp(_position, 0, array_length(__history));
        
        repeat (abs(_position - __position))
        {
            if (_position < __position)
            {
                CmdrUndo();
            }
            else
            {
                CmdrRedo();
            }
        }
        
        return true;
    }
}