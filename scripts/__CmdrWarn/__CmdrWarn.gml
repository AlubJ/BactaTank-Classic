// Feather disable all

function __CmdrWarn(_string)
{
    if (CMDR_RUNNING_FROM_IDE)
    {
        show_error($" \nCmdr:\n{_string}\n ", true);
    }
    else
    {
        show_debug_message($"Cmdr: Warning! {_string}");
    }
}