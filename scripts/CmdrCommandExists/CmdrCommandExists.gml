// Feather disable all

function CmdrCommandExists(_command)
{
    static _system = __CmdrSystem();
    
    return variable_struct_exists(_system.__commands, _command);
}