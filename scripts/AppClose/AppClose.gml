function AppClose()
{
    if (!PaneGetMaximized())
    {
        ReggieSet("window", "width", PaneGetWidth());
        ReggieSet("window", "height", PaneGetHeight());
    }
    
    ReggieSet("window", "maximized", PaneGetMaximized());
    ReggieSet("interface", "layout", UILayoutGet());
    
    ReggieSave();
    
    game_end();
}