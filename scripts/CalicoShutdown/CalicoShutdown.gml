// Feather disable all

function CalicoShutdown()
{
    static _system = __CalicoSystem();
    
    var _names = struct_get_names(_system.__owners);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        CalicoRelease(_system.__owners[$ _names[_i]]);
        _i++;
    }
    
    _names = struct_get_names(_system.__interfaces);
    
    _i = 0;
    repeat (array_length(_names))
    {
        _system.__interfaces[$ _names[_i]].Destroy();
        _i++;
    }
}