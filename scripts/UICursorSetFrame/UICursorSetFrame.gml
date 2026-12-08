// Feather disable all

function UICursorSetFrame(_cursor)
{
    static _system = __UISystem();
    _system.__cursorFrame = _cursor;
}