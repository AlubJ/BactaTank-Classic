// Feather disable all

function AppRecoveryCheck()
{
    var _path = StashDirectoryGet("cache") + APP_RECOVERY_FILE;
    
    if (!file_exists(_path))
    {
        return;
    }
    
    UIConfirm("Recover model", "The last session didn't save and is recoverable. Would you like to open it?", method({ path: _path }, function ()
    {
        AppModelLoad(path, false, true);
    }), method({ path: _path }, function ()
    {
        file_delete(path);
    }), "Open", "Discard");
}