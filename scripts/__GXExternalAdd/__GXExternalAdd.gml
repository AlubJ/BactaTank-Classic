// Feather disable all

function __GXExternalAdd(_externalFunction, _returnType)
{
    static _system = __GXSystem();
    
    static _args = [  ];
    array_resize(_args, 0);
    
    with (_system)
    {
        if (!file_exists(GX_DLL))
        {
            __GXError($"`GX.dll` cannot be found.");
        }
        
        array_push(_args, GX_DLL);
        array_push(_args, _externalFunction);
        array_push(_args, dll_cdecl);
        array_push(_args, _returnType);
        array_push(_args, argument_count - 2);
        
        var _i = 2;
        repeat (argument_count - 2)
        {
            array_push(_args, argument[_i++]);
        }
        
        __externals[$ _externalFunction] = script_execute_ext(external_define, _args);
    }
}