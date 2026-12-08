// Feather disable all

/// 
/// Return the path of the working directory with the trailing "/"
/// 
function StashDirectoryGetWorking()
{
    static _system = __StashSystem();
    
    with (_system)
    {
        return __workingDirectory;
    }
}