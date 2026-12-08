// Feather disable all

function __ArgparTryReal(_string)
{
    try
    {
        return real(_string);
    }
    catch (_error)
    {
        return undefined;
    }
}