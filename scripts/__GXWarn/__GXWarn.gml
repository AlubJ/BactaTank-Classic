// Feather disable all

/// @ignore
function __GXWarn(_string)
{
    if (GX_RUNNING_FROM_IDE)
    {
        show_error($" \nGX:\n{_string}\n ", true);
    }
    else
    {
        show_debug_message($"GX: Warning! {_string}");
    }
}