// Feather disable all

///
/// Create a new bacta project
///
/// @param {String} projectName The name of the project
/// @param {String} projectFile The file of the project
/// @param {Real} projectGame The game of the project
/// @param {Real} projectType The type of the project
function BactaProjectCreate(_projectName, _projectFile, _projectGame, _projectType)
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        if (__project != undefined)
        {
            __BactaError("Please unload the project before creating a new one.");
        }
        
        __project = __BactaProjectCreateDefault();
        
        if (_projectType == BACTA_PROJECT_TEMP)
        {
            _projectFile = StashDirectoryGetTemporary() + __GenerateGUID(true) + "/" + filename_name(_projectFile);
        }
        else
        {
            _projectFile = filename_dir(_projectFile) + "/" + filename_
        }
        
        with (__project)
        {
            name = _projectName;
            file = _projectFile;
            game = _projectGame;
            type = _projectType;
            directory = filename_dir(file);
            
            StashDirectoryAdd("projectCache", cacheDirectory);
        }
    }
}