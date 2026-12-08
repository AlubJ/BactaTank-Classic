// Feather disable all

function __BactaNU20ImporterStepDataSection()
{
    try
    {
        __ReadDataSection();
        
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}