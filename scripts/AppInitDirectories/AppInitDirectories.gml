///
/// Initialise directories
///
function AppInitDirectories()
{
    // Working directory items
    StashDirectoryAdd("themes", StashDirectoryGetWorking() + "themes/");
    StashDirectoryAdd("assets", StashDirectoryGetWorking() + "assets/");
    
    // Save directory
    StashDirectoryAdd("templates", StashDirectoryGetSave() + "templates/");
    StashDirectoryAdd("logs", StashDirectoryGetSave() + "logs/");
    StashDirectoryAdd("cache", StashDirectoryGetSave() + "cache/");
    
    // Projects
    //StashDirectoryAdd("projects", StashDirectoryGetDocuments() + "BactaTank Classic Projects/");
    
    // Temp
    StashDirectoryAdd("temporary", StashDirectoryGetTemporary() + "BactaTank Classic/");
}