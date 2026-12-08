// Feather disable all

function __UIWarn(_string)
{
    if (UI_RUNNING_FROM_IDE)
    {
        show_error($" \nUI:\n{_string}\n ", true);
    }
    else
    {
        show_debug_message($"UI: Warning! {_string}");
    }
}