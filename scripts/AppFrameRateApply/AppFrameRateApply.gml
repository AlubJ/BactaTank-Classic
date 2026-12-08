// Feather disable all

function AppFrameRateApply()
{
    static _rates = [ 30, 60, 90, 120, 144 ];
    
    var _rate = ReggieGet("display", "frameRate");
    
    if (!array_contains(_rates, _rate))
    {
        _rate = 60;
    }
    
    game_set_speed(_rate, gamespeed_fps);
}