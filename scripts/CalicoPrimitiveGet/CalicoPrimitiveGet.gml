// Feather disable all

function CalicoPrimitiveGet(_name)
{
    static _system = __CalicoSystem();
    return _system.__primitives[$ _name] ?? -1;
}