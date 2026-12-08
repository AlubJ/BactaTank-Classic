function AppInitWindowCommands()
{
    CmdrCommandAdd("window.console.toggle", function () {
        if (!LaunchConsoleIsOpen())
        {
            LaunchConsoleOpen(APP_NAME);
        }
        else
        {
            LaunchConsoleClose();
        }
    }, { allowDuringTask: true });
    
    CmdrCommandAdd("window.layout.reset", function ()
    {
        UIContextResetLayout(UIContextGetCurrent());
    }, { allowDuringTask: true });
}