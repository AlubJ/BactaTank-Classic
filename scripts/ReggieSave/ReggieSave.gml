// Feather disable all

function ReggieSave()
{
    static _system = __ReggieSystem();
    
    with (_system)
    {
        var _buffer = buffer_create(1, buffer_grow, 1);
        buffer_write(_buffer, buffer_text, json_stringify(__config));
        buffer_save(_buffer, __configFile + ".tmp");
        buffer_delete(_buffer);
        
        file_delete(__configFile);
        file_rename(__configFile + ".tmp", __configFile);
    }
}