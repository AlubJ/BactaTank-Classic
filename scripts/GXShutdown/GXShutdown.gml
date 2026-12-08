// Feather disable all

function GXShutdown()
{
    static _system = __GXSystem();

    if (!_system.__initialized)
    {
        return;
    }

    __GXShutdown();
    __GXPrimitiveReset();
    _system.__initialized = false;
}
