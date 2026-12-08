// Feather disable all

function TextureToolsLoad(_texture, _buffer)
{
    if (!buffer_exists(_buffer))
    {
        __TextureToolsWarn($"TextureToolsLoad: buffer {_buffer} does not exist");
        return false;
    }

    if (!__TextureToolsLoad(_texture, buffer_get_address(_buffer), buffer_get_size(_buffer)))
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return false;
    }

    return true;
}