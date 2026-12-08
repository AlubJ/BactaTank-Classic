// Feather disable all

function __GXExternalCall(_externalFunction)
{
    static _system = __GXSystem();
    
    static _args = [  ];
    array_resize(_args, 0);
    
    with (_system)
    {
        if (!__initialized)
        {
            __GXError($"GX has not been initialized.");
        }
        
        if (__externals[$ _externalFunction] == undefined)
        {
            __GXError($"External call to `{_externalFunction}` failed. `{_externalFunction}` has not been set.");
        }
        
        array_push(_args, __externals[$ _externalFunction]);
        
        var _i = 1;
        repeat (argument_count - 1)
        {
            array_push(_args, argument[_i++]);
        }
        
        return script_execute_ext(external_call, _args);
    }
}