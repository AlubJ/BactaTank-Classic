// Feather disable all

function AppAnimationExport(_settings)
{
    var _entry = _settings.animated ? AppPreviewGetActive() : undefined;
    var _viewport = UIWindowGet("context.model", "window.viewport");
    
    if (_settings.animated && _entry == undefined)
    {
        return false;
    }
    
    if (_viewport == undefined || !_viewport.__initialised)
    {
        UIMessage("Couldn't record", "The viewport needs to be open to record an animation.");
        return false;
    }
    
    var _step = APP_PREVIEW_GAME_FPS / _settings.fps;
    var _count = _settings.animated ? (floor((_settings.endFrame - _settings.startFrame) / _step) + 1) : max(1, round(_settings.length * _settings.fps));
    var _name = (_entry != undefined) ? _entry.name : "sequence";
    
    var _state = {
        settings: _settings,
        entry: _entry,
        name: _name,
        renderer: _viewport.GetRenderer(),
        model: BactaModelGet(),
        viewport: _viewport,
        step: _step,
        count: _count,
        cursor: 0,
        view: undefined,
        gif: -1,
        saved: false,
        resetTime: 0,
        wasPlaying: AppPreviewIsPlaying(),
    };
    
    var _steps = [
        {
            label: "Preparing",
            run: method(_state, function ()
            {
                if (view == undefined)
                {
                    AppPreviewSetPlaying(false);
                    
                    if (settings.antiAliasing > 0)
                    {
                        AppDisplayApply(settings.antiAliasing);
                    }
                    
                    view = new CalicoView(settings.width, settings.height);
                    view.SetRenderer(viewport.GetRenderer());
                    
                    if (settings.format == "gif")
                    {
                        view.SetClearColor(make_color_rgb(31, 31, 31), 1);
                        gif = gif_open(settings.width, settings.height);
                    }
                    else
                    {
                        view.SetClearColor(c_black, 0);
                    }
                    
                    resetTime = current_time;
                }
                
                if (settings.antiAliasing > 0 && current_time - resetTime < 100)
                {
                    return 0.5;
                }
                
                return true;
            }),
        },
        {
            label: "Rendering frames",
            run: method(_state, function ()
            {
                var _frame = min(settings.startFrame + cursor * step, settings.endFrame);
                
                CmdrTaskSetDescription($"Rendering frame {cursor + 1} of {count}");
                
                if (settings.animated)
                {
                    var _frame = min(settings.startFrame + cursor * step, settings.endFrame);
                    
                    __AppPreviewShow(model, entry, _frame);
                    viewport.SyncPose();
                    renderer.SetTime(_frame / APP_PREVIEW_GAME_FPS);
                }
                else
                {
                    renderer.SetTime(cursor / settings.fps);
                }
                
                view.Render(true);
                
                var _surface = view.GetSurface();
                
                if (settings.format == "gif")
                {
                    gif_add_surface(gif, _surface, max(2, round(100 / settings.fps)));
                }
                else
                {
                    var _number = string_replace_all(string_format(cursor, 4, 0), " ", "0");
                    surface_save(_surface, $"{settings.path}{name}_{_number}.png");
                }
                
                cursor++;
                
                return (cursor >= count) ? true : (cursor / count);
            }),
        },
    ];
    
    if (_settings.format == "gif")
    {
        array_push(_steps, {
            label: "Saving GIF",
            run: method(_state, function ()
            {
                gif_save(gif, settings.path);
                saved = true;
                
                return true;
            }),
        });
    }
    
    return CmdrTaskStart($"Recording {_name}", _steps, {
        cancellable: true,
        onFinish: method(_state, function (_success, _error = "")
        {
            if (gif != -1 && !saved)
            {
                buffer_delete(gif_save_buffer(gif));
            }
            
            if (view != undefined)
            {
                view.Destroy();
            }
            
            renderer.SetTime(undefined);
            
            if (settings.antiAliasing > 0)
            {
                AppDisplayApply();
            }
            
            AppPreviewRefresh();
            AppPreviewSetPlaying(wasPlaying);
            
            if (_error != "")
            {
                UIError("Couldn't record", _error);
            }
        }),
    });
}