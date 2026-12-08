// Feather disable all

function AppTemplatesGetCount()
{
    static _system = __AppSystem();
    
    return array_length(_system.__templates);
}