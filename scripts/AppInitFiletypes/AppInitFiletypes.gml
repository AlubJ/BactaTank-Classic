///
/// Initialise the filetypes used by BactaTank
///
function AppInitFiletypes()
{
    // Bacta Specific
    StashFileTypeAdd("bproj", "BactaTank Project", "*.bproj");
    StashFileTypeAdd("bchar", "BactaTank Character", "*.bchar");
    StashFileTypeAdd("bmodel", "BactaTank Model", "*.bmodel");
    StashFileTypeAdd("bmesh", "BactaTank Mesh", "*.bmesh");
    StashFileTypeAdd("bloc", "BactaTank Locator", "*.bloc");
    StashFileTypeAdd("barm", "BactaTank Armature", "*.barm");
    StashFileTypeAdd("bmat", "BactaTank Material", "*.bmat");
    
    // Game Formats
    StashFileTypeAdd("ghg", "TtGames Model", "*.ghg");
    StashFileTypeAdd("gsc", "TtGames Scene", "*.gsc");
    StashFileTypeAdd("an3", "TtGames Animation", "*.an3");
    StashFileTypeAdd("bsa", "TtGames Shape Animation", "*.bsa");
    
    // Generic
    StashFileTypeAdd("txt", "Text File", "*.txt");
    StashFileTypeAdd("png", "Portable Network Graphics", "*.png");
    StashFileTypeAdd("dds", "Direct Draw Surface", "*.dds");
    
    // File handlers
    StashHandlerAdd(".png", function (_filepath) {
        return sprite_add(_filepath, 1, false, false, 0, 0);
    });
    
    StashHandlerAdd(".txt", function (_filepath) {
        var _buffer = buffer_load(_filepath);
        var _string = buffer_read(_buffer, buffer_text);
        buffer_delete(_buffer);
        return _string;
    });
    
    StashHandlerAdd(".hlsl", function (_filepath) {
        var _buffer = buffer_load(_filepath);
        var _string = buffer_read(_buffer, buffer_text);
        buffer_delete(_buffer);
        return _string;
    });
    
    StashHandlerAdd(".json", function (_filepath) {
        var _buffer = buffer_load(_filepath);
        var _string = buffer_read(_buffer, buffer_text);
        buffer_delete(_buffer);
        return json_parse(_string);
    });
}