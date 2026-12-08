// Feather disable all

function __BactaNU20ImporterStepPointers()
{
    try
    {
        __ParsePNTR();
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}