// Feather disable all

function AppViewportSaveImage(_settings)
{
    var _viewport = UIWindowGet("context.model", "window.viewport");
    
    if (_viewport == undefined || !_viewport.__initialised)
    {
        UIMessage("Couldn't save the view", "The viewport needs to be open to save it.");
        return false;
    }
    
    var _state = {
        settings: _settings,
        viewport: _viewport,
        view: undefined,
        resetTime: 0,
    };
    
    var _steps = [
        {
            label: "Preparing",
            run: method(_state, function ()
            {
                if (view == undefined)
                {
                    if (settings.antiAliasing > 0)
                    {
                        AppDisplayApply(settings.antiAliasing);
                    }
                    
                    view = new CalicoView(settings.width, settings.height);
                    view.SetRenderer(viewport.GetRenderer());
                    view.SetClearColor(c_black, 0);
                    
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
            label: "Saving",
            run: method(_state, function ()
            {
                viewport.SyncPose();
                view.Render(true);
                surface_save(view.GetSurface(), settings.path);
                
                return true;
            }),
        },
    ];
    
    return CmdrTaskStart("Saving view", _steps, {
        cancellable: true,
        onFinish: method(_state, function (_success, _error = "")
        {
            if (view != undefined)
            {
                view.Destroy();
            }
            
            if (settings.antiAliasing > 0)
            {
                AppDisplayApply();
            }
            
            if (_error != "")
            {
                UIError("Couldn't save the view", _error);
            }
        }),
    });
}