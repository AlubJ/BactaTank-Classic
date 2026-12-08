///
/// Set the function that builds a context's default dock layout
///
/// @param {String} context
/// @param {Function} builder function(dockId, width, height, windowsByUid)
function UIContextSetLayout(_context, _builder)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (variable_struct_exists(__contexts, _context))
        {
            __contexts[$ _context].layout = _builder;
        }
    }
}