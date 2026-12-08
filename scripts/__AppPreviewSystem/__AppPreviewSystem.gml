function __AppPreviewSystem()
{
    static _system = undefined;
    if (_system != undefined) return _system;
    
    _system = {  };
    with (_system)
    {
        __entries = [  ];
        __active = undefined;
        __frame = 0;
        __playing = false;
        __stopped = false;
        __fps = APP_PREVIEW_GAME_FPS;
        __serial = -1;
        
        __appliedEntry = undefined;
        __appliedFrame = -1;
    }
    
    return _system;
}