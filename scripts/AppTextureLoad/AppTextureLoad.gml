// Feather disable all

function AppTextureLoad(_path, _onLoaded)
{
    var _state = {
        loader: new BactaTextureLoader(_path),
        model: BactaModelGet(),
        onLoaded: _onLoaded,
        path: _path,
    };
    
    var _steps = _state.loader.GetSteps();
    
    array_push(_steps, { label: "Uploading texture", run: method(_state, function ()
    {
        CalicoTextureUpload(loader.__texture);
        return true;
    })});
    
    return CmdrTaskStart($"Loading {StashFilenameName(_path)}", _steps, {
        cancellable: true,
        onFinish: method(_state, function (_success)
        {
            if (_success && BactaModelGet() == model)
            {
                var _texture = loader.GetTexture();
                _texture.path = path;
                
                onLoaded(_texture);
            }
            else if (loader.GetError() != "")
            {
                UIMessage("Couldn't load texture", loader.GetError());
            }
            
            loader.Destroy();
        })
    });
}