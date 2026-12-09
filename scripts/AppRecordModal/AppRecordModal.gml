function AppRecordModal() : UIModal() constructor
{
    static __formats = [ "PNG Sequence", "GIF" ];
    static __sources = [ "Animation", "Time" ];
    static __antiAliasingNames = [ "Off", "2x", "4x", "8x" ];
    static __antiAliasingValues = [ 0, 2, 4, 8 ];
    
    __format = 0;
    __source = 0;
    __directory = "";
    __file = "";
    __fps = 30;
    __width = 512;
    __height = 512;
    __start = 0;
    __end = 0;
    __length = 2;
    __antiAliasing = 0;
    
    static init = function ()
    {
        var _entry = AppPreviewGetActive();
        var _folder = filename_path(BactaModelGetPath());
        var _name = (_entry != undefined) ? _entry.name : "sequence";
        var _viewport = UIWindowGet("context.model", "window.viewport");
        
        __source = (_entry != undefined) ? 0 : 1;
        __directory = _folder;
        __file = _folder + _name + ".gif";
        __fps = APP_PREVIEW_GAME_FPS;
        __start = 0;
        __end = max(0, AppPreviewGetLength() - 1);
        
        if (_viewport != undefined && _viewport.__initialised)
        {
            var _size = _viewport.GetViewSize();
            
            __width = clamp(_size[0], 16, 4096);
            __height = clamp(_size[1], 16, 4096);
        }
    }
    
    static render = function (_width, _height)
    {
        var _last = max(0, AppPreviewGetLength() - 1);
        var _animation = (AppPreviewGetActive() != undefined);
        
        if (!_animation)
        {
            __source = 1;
        }
        
        ImGuiSetNextWindowSizeConstraints(0, 0, 1000000, PaneGetHeight() * 0.5);
        
        if (ImGuiBeginChild("Record", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY))
        {
            UIFormBegin(140);
            
            __format = UIRowCombo("Format", __format, __formats, 0);
            
            if (__format == 0)
            {
                __directory = UIRowFile("Folder", __directory, UI_FILE_MODE_FOLDER, [  ], undefined, "Record To Folder");
            }
            else
            {
                __file = UIRowFile("File", __file, UI_FILE_MODE_SAVE, [ "gif" ], undefined, "Record GIF");
            }
            
            ImGuiBeginDisabled(!_animation);
            __source = UIRowCombo("Record", __source, __sources);
            ImGuiEndDisabled();
            
            __fps = clamp(UIRowInt("Frames Per Second", __fps, 1, 1, 60, "%d", APP_PREVIEW_GAME_FPS), 1, 60);
            __width = clamp(UIRowInt("Width", __width, 1, 16, 4096, "%d px"), 16, 4096);
            __height = clamp(UIRowInt("Height", __height, 1, 16, 4096, "%d px"), 16, 4096);
            
            var _count = 0;
            
            if (__source == 0)
            {
                __start = clamp(UIRowInt("Start Frame", __start, 1, 0, _last, "%d", 0), 0, _last);
                __end = clamp(UIRowInt("End Frame", __end, 1, 0, _last, "%d", _last), 0, _last);
                _count = (__end >= __start) ? (floor((__end - __start) * __fps / APP_PREVIEW_GAME_FPS) + 1) : 0;
            }
            else
            {
                __length = clamp(UIRowFloat("Length", __length, 0.05, 0.1, 60, "%.2f s", 2), 0.1, 60);
                _count = max(1, round(__length * __fps));
            }
            
            __antiAliasing = UIRowCombo("Anti-Aliasing", __antiAliasing, __antiAliasingNames, 0);
            
            UIRowValue("Frames", _count);
            
            UIFormEnd();
        }
        
        ImGuiEndChild();
        ImGuiSpacing();
        
        var _buttonWidth = 100;
        var _buttonSpacing = 8;
        var _path = (__format == 0) ? __directory : __file;
        var _ready = (_path != "" && (__source == 1 || __end >= __start));
        
        UIAlignCenter(_buttonWidth * 2 + _buttonSpacing);
        
        ImGuiBeginDisabled(!_ready);
        
        if (ImGuiButton("Record", _buttonWidth))
        {
            if (__format == 0)
            {
                var _char = string_char_at(_path, string_length(_path));
                
                if (_char != "/" && _char != "\\")
                {
                    _path += "/";
                }
            }
            else if (StashFilenameExt(_path) != ".gif")
            {
                _path += ".gif";
            }
            
            var _settings = {
                format: (__format == 0) ? "png" : "gif",
                path: _path,
                fps: __fps,
                width: __width,
                height: __height,
                animated: (__source == 0),
                startFrame: __start,
                endFrame: __end,
                length: __length,
                antiAliasing: __antiAliasingValues[__antiAliasing],
            };
            
            UIModalClose();
            AppAnimationExport(_settings);
        }
        
        ImGuiEndDisabled();
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (ImGuiButton("Cancel", _buttonWidth))
        {
            UIModalClose();
        }
    }
}