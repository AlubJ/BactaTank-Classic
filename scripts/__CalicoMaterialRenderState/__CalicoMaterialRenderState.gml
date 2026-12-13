// Feather disable all

function __CalicoMaterialRenderState(_material)
{
    static _system = __CalicoSystem();
    static _layout = BactaMaterialGetBits().renderState;
    
    var _blend = _layout.Get(_material.renderState, "BLEND");
    var _cull = _layout.Get(_material.renderState, "CULL");
    var _zmode = _layout.Get(_material.renderState, "ZMODE");
    var _key = string((_blend << 4) | (_cull << 2) | _zmode);
    
    var _state = _system.__materialStates[$ _key];
    
    if (_state != undefined)
    {
        return _state;
    }
    
    var _description = { name: $"CalicoMaterial{_key}" };
    
    switch (_blend)
    {
        case 1:
        {
            _description.base = GX_RENDERSTATE_ALPHA;
            break;
        }
        case 2:
        {
            _description.base = GX_RENDERSTATE_ALPHA;
            _description.dstColor = GX_BLEND_ONE;
            break;
        }
        case 3:
        {
            _description.base = GX_RENDERSTATE_ALPHA;
            _description.colorOp = GX_BLEND_OP_REV_SUBTRACT;
            _description.srcColor = GX_BLEND_ZERO;
            _description.dstColor = GX_BLEND_INV_SRC_ALPHA;
            break;
        }
        case 13:
        {
            _description.writeMask = 0;
            break;
        }
    }
    
    // ZMODE
    _description.depthTest = ((_zmode & 2) == 0);
    _description.depthWrite = ((_zmode & 1) == 0);
    _description.depthFunc = GX_COMPARISON_LESS_EQUAL;
    
    switch (_cull)
    {
        case 0:
        {
            _description.cull = GX_CULL_BACK;
            break;
        }
        case 1:
        {
            _description.cull = GX_CULL_FRONT;
            break;
        }
        default:
        {
            _description.cull = GX_CULL_NONE;
            break;
        }
    }
    
    _state = CalicoResourceRegister(_system.__materialStateOwner, CALICO_RESOURCE_RENDER_STATE, GXRenderStateCreate(_description));
    _system.__materialStates[$ _key] = _state;
    
    return _state;
}