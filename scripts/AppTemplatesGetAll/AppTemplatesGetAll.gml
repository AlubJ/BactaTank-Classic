// Feather disable all

function AppTemplatesGetAll()
{
    static _system = __AppSystem();
    
    return _system.__templates;
}