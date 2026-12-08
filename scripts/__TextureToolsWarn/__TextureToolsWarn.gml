// Feather disable all

/// @ignore
function __TextureToolsWarn(_string)
{
    if (TEXTURE_TOOLS_RUNNING_FROM_IDE)
    {
        show_error($" \nTextureTools:\n{_string}\n ", true);
    }
    else
    {
        show_debug_message($"TextureTools: Warning! {_string}");
    }
}