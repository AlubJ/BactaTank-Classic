// Feather disable all

function __BactaNU20ImporterStepHeader()
{
    try
    {
        // Validate the file
        if (!buffer_exists(__buffer) || buffer_get_size(__buffer) < BACTA_NU20_HEADER_SIZE)
        {
            __BactaFail($"Empty, too small or non-existent buffer given to importer.");
        }
        
        var _timer = get_timer();
        
        __file.order = __GetOrder();
        __ParseNU20();
        __ParseHEAD();
        __file.type = __GetType();
        
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}