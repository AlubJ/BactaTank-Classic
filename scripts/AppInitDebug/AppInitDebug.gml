///
/// Register the built-in debug sources
///
function AppInitDebug()
{
    AppDebugSourceAdd("GameMaker", __AppDebugGameMaker);
    AppDebugSourceAdd("GX", __AppDebugGX);
    AppDebugSourceAdd("Viewport", __AppDebugViewport);
    AppDebugSourceAdd("Cmdr", __AppDebugCmdr);
    AppDebugSourceAdd("Log", __AppDebugLog);
}