// Feather disable all

function AppTextureSwizzle(_source, _destination, _from, _to)
{
    static _channels = "RGBA";
    
    var _order = "";
    var _invert = "";
    
    var _i = 1;
    repeat (4)
    {
        var _char = string_char_at(_to, _i);
        var _upper = string_upper(_char);
        var _position = string_pos(_upper, _from);
        
        _order += (_position > 0) ? string_char_at(_channels, _position) : _upper;
        
        if (_char != _upper)
        {
            _invert += string_char_at(_channels, _i);
        }
        
        _i++;
    }
    
    var _state = {
        source: _source,
        destination: _destination,
        description: $"{_from} - {_to}",
        order: _order,
        invert: _invert,
        texture: -1,
        output: -1,
        error: "",
    };
    
    var _read = method(_state, function ()
    {
        var _buffer = buffer_load(source);
        
        if (_buffer == -1)
        {
            error = $"Couldn't read {StashFilenameName(source)}.";
            return false;
        }
        
        texture = TextureToolsCreate();
        
        var _loaded = (texture != -1) && TextureToolsLoad(texture, _buffer);
        buffer_delete(_buffer);
        
        if (!_loaded)
        {
            error = $"Couldn't load {StashFilenameName(source)}. It may be in a format TextureTools can't read.";
            return false;
        }
        
        return true;
    });
    
    var _swizzle = method(_state, function ()
    {
        if (!TextureToolsSwizzle(texture, order))
        {
            error = $"Couldn't swizzle {StashFilenameName(source)}.";
            return false;
        }
        
        if (invert != "" && !TextureToolsInvert(texture, invert))
        {
            error = $"Couldn't invert the channels of {StashFilenameName(source)}.";
            return false;
        }
        
        return true;
    });
    
    var _encode = method(_state, function ()
    {
        if (StashFilenameExt(destination) == ".dds")
        {
            output = TextureToolsGetDDS(texture, TEXTURE_TOOLS_AUTO, TEXTURE_TOOLS_MIPS_MAX);
        }
        else
        {
            output = TextureToolsGetPNG(texture);
        }
        
        if (output == -1)
        {
            error = $"Couldn't encode {StashFilenameName(destination)}.";
            return false;
        }
        
        return true;
    });
    
    var _write = method(_state, function ()
    {
        buffer_save(output, destination);
        return true;
    });
    
    return CmdrTaskStart($"Swizzling {StashFilenameName(_source)}", [
        { label: "Reading", run: _read },
        { label: "Swizzling", run: _swizzle },
        { label: "Encoding", run: _encode },
        { label: "Writing", run: _write },
    ], {
        cancellable: true,
        cleanup: method(_state, function ()
        {
            if (texture != -1)
            {
                TextureToolsDestroy(texture);
                texture = -1;
            }
            
            if (output != -1)
            {
                buffer_delete(output);
                output = -1;
            }
        }),
        onFinish: method(_state, function (_success)
        {
            if (_success)
            {
                LaunchLog($"Swizzled {source} ({description}) to {destination}");
            }
            else if (error != "")
            {
                UIMessage("Couldn't swizzle image", error);
            }
        })
    });
}