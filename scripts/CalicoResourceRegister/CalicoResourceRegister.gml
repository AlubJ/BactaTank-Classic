// Feather disable all

function CalicoResourceRegister(_owner, _kind, _handle)
{
    static _system = __CalicoSystem();
    
    if (_handle == -1)
    {
        return -1;
    }
    
    var _gpu = _owner[$ "__gpu"];
    
    if (_gpu == undefined)
    {
        var _id = _system.__nextOwner;
        _system.__nextOwner++;
        
        _gpu = {
            id: _id,
            resources: [  ],
            Release: method(_owner, function()
            {
                CalicoRelease(self);
            })
        };
        
        _owner.__gpu = _gpu;
        _system.__owners[$ string(_id)] = _owner;
    }
    
    array_push(_gpu.resources, { kind: _kind, handle: _handle });
    return _handle;
}