// Feather disable all

function __BactaNU20ExporterStepWriteData()
{
    try
    {
        __write.data = __WriteData();
        
        if (__file.version >= 3)
        {
            __export.root.fields.dataSize = buffer_get_size(__write.data);
            __export.root.fields.textureDataSize = __export.textureBytes;
        }
        
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}