// Feather disable all

function __BactaNU20ExporterStepFromModel()
{
    try
    {
        __FromModel(__model);
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}