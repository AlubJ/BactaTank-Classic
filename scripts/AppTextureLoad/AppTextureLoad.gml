// Feather disable all

function AppTextureLoad(_path, _onLoaded, _options = undefined)
{
    if (_options == undefined && StashFilenameExt(_path) == ".png")
    {
        UIModalOpen("modal.textureImport", [ _path ], method({ path: _path, onLoaded: _onLoaded }, function (_result)
        {
            if (_result != undefined)
            {
                AppTextureLoad(path, onLoaded, _result);
            }
        }));
        
        return false;
    }
    
    var _state = {
        loader: new BactaTextureLoader(_path, _options),
        model: BactaModelGet(),
        onLoaded: _onLoaded,
        path: _path,
        options: _options,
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
                _texture.importOptions = options;
                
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