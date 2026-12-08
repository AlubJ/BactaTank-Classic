function UICursorSet(_cursor)
{
    static _system = __UISystem();
    _system.__cursorOverride = _cursor;
}