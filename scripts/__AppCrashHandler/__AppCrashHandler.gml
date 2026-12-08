// Feather disable all

function __AppCrashHandler(_exception)
{
    try
    {
        var _pad = function (_value)
        {
            return string_replace_all(string_format(_value, 2, 0), " ", "0");
        };
        
        var _name = $"crash_{current_year}_{_pad(current_month)}_{_pad(current_day)}_{_pad(current_hour)}_{_pad(current_minute)}_{_pad(current_second)}.txt";
        var _file = file_text_open_write(StashDirectoryGet("logs") + _name);
        
        if (_file != -1)
        {
            var _lines = LaunchLogGetHistory();
            
            var _i = 0;
            repeat (array_length(_lines))
            {
                file_text_write_string(_file, _lines[_i].text);
                file_text_writeln(_file);
                _i++;
            }
            
            file_text_writeln(_file);
            file_text_write_string(_file, __BactaFormatError(_exception));
            file_text_close(_file);
        }
        
        var _model = BactaModelGet();
        
        if (_model != undefined && !_model.IsReadOnly() && BactaModelIsDirty())
        {
            var _buffer = BactaModelSerialize(_model, {
                exportPath: BactaModelGetExportPath(),
                exportVersion: BactaModelGetExportVersion(),
            });
            
            buffer_save(_buffer, StashDirectoryGet("cache") + APP_RECOVERY_FILE);
            buffer_delete(_buffer);
        }
    }
    catch (_e)
    {
        // oopsies fatal error
    }
    
    show_message($"An unhandled exception has ocurred: \"{_exception.message}\"\n\nThe full log has been saved to \"{StashDirectoryGet("logs") + _name}\"");
    
    return 0;
}