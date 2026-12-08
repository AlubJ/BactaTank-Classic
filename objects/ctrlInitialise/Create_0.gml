/// @desc Begin initialisation of BactaTank

// Set the window size
PaneSet(640, 480, undefined, undefined, false, false, true);

// Initter
initter = new Initter();

// Log position
initLogX = 16;
initLogY = 16;
initLogYSpace = 16;

// Set window cursor to load
PaneSetCursor(cr_hourglass);

// Begin
initter.Add(undefined, $"Initialising {APP_NAME}");

// Register misc stuff
initter.Add(function ()
{
    AppInitCommandParams();
    AppInitCommands();
    AppInitShortcuts();
    AppInitFiletypes();
    AppInitDirectories();
    AppInitAssets();
    
    if (!BACTA_RUNNING_FROM_IDE)
    {
        exception_unhandled_handler(__AppCrashHandler);
    }
}, "Loading user config");

// Load user config
initter.Add(function ()
{
    AppInitConfig();
    ReggieLoad();
    
}, "Applying user config");

// Apply user config
initter.Add(function ()
{
    if (ReggieGet("interface", "keybinds") != undefined)
    {
        CutterBindsImport(ReggieGet("interface", "keybinds"));
    }
    
    AppDisplayApply();
    AppFrameRateApply();
}, "Loading themes");

// Load themes
initter.Add(function ()
{
    AppInitThemes();
}, "Loading recent files and templates");

// Load recent files and templates
initter.Add(function ()
{
    AppRecentFilesLoad();
    AppTemplatesLoad();
}, "Loading UI");

// Load UI
initter.Add(function ()
{
    AppInitUI();
    
    if (ReggieGet("interface", "restoreLayout"))
    {
        UILayoutSet(ReggieGet("interface", "layout"));
    }
    
    AppInitTasks();
    UIThemeSet(ReggieGet("interface", "theme"));
}, "Starting");

// Finish loading
initter.Add(function ()
{
    AppInitWindow();
    
    var _path = ArgparGet("default");
    if (_path != "")
    {
        if (StashFilenameExt(_path) == ".ghg" || StashFilenameExt(_path) == ".gsc")
        {
            CmdrCommandRun("file.import", [ _path ]);
        }
        else if (StashFilenameExt(_path) == ".bmodel")
        {
            CmdrCommandRun("file.open", [ _path ]);
        }
        else
        {
            UIModalOpen("modal.welcome");
            UIMessage("Couldn't import model", "Model file passed in is not a GHG, GSC or bmodel file.");
        }
    }
    else
    {
        UIModalOpen("modal.welcome");
    }
    
    AppRecoveryCheck();
    
    room_goto(scnMain);
}, "");

//show_debug_overlay(true);