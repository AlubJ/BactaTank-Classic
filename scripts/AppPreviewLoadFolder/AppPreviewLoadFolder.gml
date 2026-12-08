// Feather disable all

function AppPreviewLoadFolder(_directory)
{
    var _files = array_concat(StashFindFiles(_directory, "*.an3", 0, 0), StashFindFiles(_directory, "*.bsa", 0, 0));
    
    if (array_length(_files) == 0)
    {
        UIMessage("No animations found", $"There are no .an3 or .bsa files in {_directory}.");
        return false;
    }
    
    return AppPreviewLoadFiles(_files, $"Opening {filename_name(string_trim_end(_directory, [ "/", "\\" ]))}");
}