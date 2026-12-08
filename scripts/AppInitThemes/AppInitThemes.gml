///
/// Initialise themes
///
function AppInitThemes()
{
    var _themes = StashFindFiles(StashDirectoryGet("themes"), "*", fa_directory, 0);
    
    var _i = 0;
    repeat (array_length(_themes))
    {
        if (file_exists(_themes[_i] + "theme.yml"))
        {
            UIThemeAdd(_themes[_i] + "theme.yml");
        }
        _i++;
    }
}