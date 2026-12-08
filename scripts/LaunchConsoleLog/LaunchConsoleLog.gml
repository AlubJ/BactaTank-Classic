// Feather disable all

function LaunchConsoleLog(_text)
{
    return bool(__LaunchConsoleWrite(string(_text) + "\n"));
}