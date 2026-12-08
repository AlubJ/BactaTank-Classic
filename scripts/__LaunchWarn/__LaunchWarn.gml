// Feather disable all

/// @ignore
function __LaunchWarn(_string)
{
    if (LAUNCH_RUNNING_FROM_IDE)
    {
        show_error($" \nLaunch:\n{_string}\n ", true);
    }
    else
    {
        show_debug_message($"Launch: Warning! {_string}");
    }
}