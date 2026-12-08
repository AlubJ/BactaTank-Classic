// Feather disable all

function CalicoRelease(_owner)
{
    static _system = __CalicoSystem();
    
    var _gpu = _owner[$ "__gpu"];
    
    if (_gpu == undefined)
    {
        return;
    }
    
    var _resources = _gpu.resources;
    
    var _i = 0;
    repeat (array_length(_resources))
    {
        var _resource = _resources[_i];
        var _handle = _resource.handle;
        
        switch (_resource.kind)
        {
            case CALICO_RESOURCE_VERTEX_BUFFER:
                if (GXVertexBufferExists(_handle))
                {
                    GXVertexBufferDestroy(_handle);
                }
                
                break;
            case CALICO_RESOURCE_INDEX_BUFFER:
                if (GXIndexBufferExists(_handle))
                {
                    GXIndexBufferDestroy(_handle);
                }
                
                break;
            case CALICO_RESOURCE_TEXTURE:
                if (GXTextureExists(_handle))
                {
                    GXTextureDestroy(_handle);
                }
                
                break;
            case CALICO_RESOURCE_SAMPLER:
                if (GXSamplerExists(_handle))
                {
                    GXSamplerDestroy(_handle);
                }
                
                break;
            case CALICO_RESOURCE_RENDER_STATE:
                if (GXRenderStateExists(_handle))
                {
                    GXRenderStateDestroy(_handle);
                }
                
                break;
        }
        
        _i++;
    }
    
    struct_remove(_system.__owners, string(_gpu.id));
    _owner.__gpu = undefined;
}