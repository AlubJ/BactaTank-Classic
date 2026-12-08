function UICursorReset()
{
    static _system = __UISystem();
    _system.__cursorOverride = undefined;
}