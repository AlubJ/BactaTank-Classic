/// @ignore
function __AppDebugGameMaker()
{
    static _frames = array_create(600, 0);
    static _offset = 0;
    static _memory = undefined;
    static _memoryTimer = 0;
    
    var _ms = delta_time / 1000;
    
    _frames[_offset] = _ms;
    _offset = (_offset + 1) mod array_length(_frames);
    
    ImGuiPlotLines("##frameTimes", _frames, _offset, $"{string_format(_ms, 0, 2)} ms", 0, 50, ImGuiGetContentRegionAvailX(), 48);
    
    if (_memoryTimer <= 0)
    {
        _memory = debug_event("DumpMemory", true);
        _memoryTimer = 30;
    }
    
    _memoryTimer--;
    
    var _gc = gc_get_stats();
    
    __AppDebugValues("##gamemaker", {
        fps: fps,
        fpsReal: fps_real,
        frameMs: _ms,
        targetFps: game_get_speed(gamespeed_fps),
        instances: instance_count,
        memoryBytes: is_struct(_memory) ? _memory.totalUsed : undefined,
        peakMemoryBytes: is_struct(_memory) ? _memory.peakUsage : undefined,
        gcCollected: _gc.objects_collected,
        gcMs: _gc.collection_time / 1000,
    }, [ "fps", "fpsReal", "frameMs", "targetFps", "instances", "memoryBytes", "peakMemoryBytes", "gcCollected", "gcMs" ]);
}