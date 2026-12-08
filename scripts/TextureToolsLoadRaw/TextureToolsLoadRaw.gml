// Feather disable all

function TextureToolsLoadRaw(_texture, _buffer, _width, _height)
{
    if (!buffer_exists(_buffer))
    {
        __TextureToolsWarn($"TextureToolsLoadRaw: buffer {_buffer} does not exist");
        return false;
    }

    if (!__TextureToolsLoadRaw(_texture, buffer_get_address(_buffer), buffer_get_size(_buffer), _width, _height))
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return false;
    }

    return true;
}