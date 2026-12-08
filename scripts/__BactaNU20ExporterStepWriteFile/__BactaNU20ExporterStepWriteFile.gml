// Feather disable all

function __BactaNU20ExporterStepWriteFile()
{
    try
    {
        __output = __WriteContainer(__write.nu20, __write.data);
        
        buffer_delete(__write.nu20);
        buffer_delete(__write.data);
        
        __write.nu20 = undefined;
        __write.data = undefined;
        
        var _i = 0;
        repeat (array_length(__encode.buffers))
        {
            buffer_delete(__encode.buffers[_i]);
            _i++;
        }
        
        __encode.buffers = [  ];
        __encode.meshBuffers = [  ];
        
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}