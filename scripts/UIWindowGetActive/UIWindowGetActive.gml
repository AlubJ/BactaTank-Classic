function UIWindowGetActive()
{
    static _system = __UISystem();
    return _system.__activeWindow;
}