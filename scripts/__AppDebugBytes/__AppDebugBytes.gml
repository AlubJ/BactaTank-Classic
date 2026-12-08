/// @ignore
function __AppDebugBytes(_bytes)
{
    static _units = [ "B", "KB", "MB", "GB" ];
    
    _bytes = real(_bytes);
    
    var _unit = 0;
    repeat (array_length(_units) - 1)
    {
        if (_bytes < 1024)
        {
            break;
        }
        
        _bytes /= 1024;
        _unit++;
    }
    
    if (_unit == 0)
    {
        return $"{_bytes} B";
    }
    
    return $"{string_format(_bytes, 0, 2)} {_units[_unit]}";
}