// Feather disable all

function __BactaNU20ExporterStepWriteNU20()
{
    try
    {
        __write.nu20 = __WriteNU20(__export.root, (__file.version >= 3) ? -1 : 0);
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}