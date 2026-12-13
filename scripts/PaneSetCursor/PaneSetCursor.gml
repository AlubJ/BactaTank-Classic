// Feather disable all

///
/// Set the window cursor
///
/// @param {Id.Cursor} cursor The cursor type to use.
function PaneSetCursor(_cursor)
{
    static _system = __PaneSystem();
    
    with (_system)
    {
        if (_cursor == __cursor)
        {
            return;
        }
        
        __cursor = _cursor;
        window_set_cursor(_cursor);
    }
}