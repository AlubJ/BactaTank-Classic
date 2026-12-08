function UIContextResetLayout(_context)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (variable_struct_exists(__contexts, _context))
        {
            __contexts[$ _context].layoutReset = true;
        }
    }
}