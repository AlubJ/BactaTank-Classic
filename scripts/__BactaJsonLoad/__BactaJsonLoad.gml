// Feather disable all

function __BactaJsonLoad(_path, _what)
{
    if (!file_exists(_path))
    {
        __BactaFail($"{_path} doesn't exist.");
    }
    
    var _buffer = buffer_load(_path);
    
    if (_buffer == -1)
    {
        __BactaFail($"{_path} couldn't be read.");
    }
    
    var _json = buffer_read(_buffer, buffer_text);
    buffer_delete(_buffer);
    
    try
    {
        return json_parse(_json);
    }
    catch (_e)
    {
        __BactaFail($"The {_what} file is damaged and couldn't be read.");
    }
}