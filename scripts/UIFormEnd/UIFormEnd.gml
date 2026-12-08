// Feather disable all

function UIFormEnd()
{
    static _system = __UISystem();
    
    if (array_length(_system.__formStack) == 0)
    {
        __UIWarn("UIFormEnd was called without a matching UIFormBegin.");
        return;
    }
    
    _system.__formLabelWidth = array_pop(_system.__formStack);
}