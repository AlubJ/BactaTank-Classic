// Feather disable all

function __CalicoMaterialSampler(_material)
{
    static _system = __CalicoSystem();
    static _layout = BactaMaterialGetBits().renderState;
    static _modes = [ GX_ADDRESS_WRAP, GX_ADDRESS_CLAMP, GX_ADDRESS_MIRROR, GX_ADDRESS_BORDER ];
    
    var _u = _layout.Get(_material.renderState, "ADDRESS_U");
    var _v = _layout.Get(_material.renderState, "ADDRESS_V");
    var _key = string((_u << 2) | _v);
    
    var _sampler = _system.__materialSamplers[$ _key];
    
    if (_sampler != undefined)
    {
        return _sampler;
    }
    
    _sampler = CalicoResourceRegister(_system.__materialStateOwner, CALICO_RESOURCE_SAMPLER, GXSamplerCreate({
        name: $"CalicoLayerSampler{_key}",
        filter: GX_FILTER_LINEAR,
        addressU: _modes[_u],
        addressV: _modes[_v],
    }));
    
    _system.__materialSamplers[$ _key] = _sampler;
    
    return _sampler;
}