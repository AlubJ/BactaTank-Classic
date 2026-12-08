// Feather disable all

function AppRecentFilesSave()
{
    static _system = __AppSystem();
    
    var _buffer = buffer_create(1, buffer_grow, 1);
    buffer_write(_buffer, buffer_text, json_stringify(_system.__recentFiles, true));
    buffer_save(_buffer, StashDirectoryGetSave() + "recents.json");
    buffer_delete(_buffer);
}