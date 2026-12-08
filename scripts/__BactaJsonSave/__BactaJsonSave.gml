// Feather disable all

function __BactaJsonSave(_data, _path)
{
    var _json = json_stringify(_data, true);
    
    var _buffer = buffer_create(string_byte_length(_json), buffer_fixed, 1);
    buffer_write(_buffer, buffer_text, _json);
    buffer_save(_buffer, _path);
    buffer_delete(_buffer);
}