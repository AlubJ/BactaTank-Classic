// Feather disable all

function GXRenderStateCreate(_description = {})
{
    if (!is_struct(_description))
    {
        __GXError("GXRenderStateCreate: the description must be a struct (or left out)");
    }
    
    var _handle = __GXRenderStateCreate(_description[$ "base"] ?? GX_RENDERSTATE_OPAQUE, _description[$ "name"] ?? "");
    
    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
        return -1;
    }
    
    var _result = true;

    if (struct_exists(_description, "blend")) { _result = GXRenderStateSetBlend(_handle, _description.blend) && _result; }
    if (struct_exists(_description, "srcColor")) { _result = GXRenderStateSetSrcColor(_handle, _description.srcColor) && _result; }
    if (struct_exists(_description, "dstColor")) { _result = GXRenderStateSetDstColor(_handle, _description.dstColor) && _result; }
    if (struct_exists(_description, "colorOp")) { _result = GXRenderStateSetColorOp(_handle, _description.colorOp) && _result; }
    if (struct_exists(_description, "srcAlpha")) { _result = GXRenderStateSetSrcAlpha(_handle, _description.srcAlpha) && _result; }
    if (struct_exists(_description, "dstAlpha")) { _result = GXRenderStateSetDstAlpha(_handle, _description.dstAlpha) && _result; }
    if (struct_exists(_description, "alphaOp")) { _result = GXRenderStateSetAlphaOp(_handle, _description.alphaOp) && _result; }
    if (struct_exists(_description, "writeMask")) { _result = GXRenderStateSetWriteMask(_handle, _description.writeMask) && _result; }
    if (struct_exists(_description, "alphaToCoverage")) { _result = GXRenderStateSetAlphaToCoverage(_handle, _description.alphaToCoverage) && _result; }
    if (struct_exists(_description, "blendFactor")) { _result = GXRenderStateSetBlendFactor(_handle, _description.blendFactor) && _result; }
    if (struct_exists(_description, "depthTest")) { _result = GXRenderStateSetDepthTest(_handle, _description.depthTest) && _result; }
    if (struct_exists(_description, "depthWrite")) { _result = GXRenderStateSetDepthWrite(_handle, _description.depthWrite) && _result; }
    if (struct_exists(_description, "depthFunc")) { _result = GXRenderStateSetDepthFunc(_handle, _description.depthFunc) && _result; }
    if (struct_exists(_description, "cull")) { _result = GXRenderStateSetCull(_handle, _description.cull) && _result; }
    if (struct_exists(_description, "fill")) { _result = GXRenderStateSetFill(_handle, _description.fill) && _result; }
    if (struct_exists(_description, "frontFace")) { _result = GXRenderStateSetFrontFace(_handle, _description.frontFace) && _result; }
    if (struct_exists(_description, "depthBias")) { _result = GXRenderStateSetDepthBias(_handle, _description.depthBias) && _result; }
    if (struct_exists(_description, "slopeScaledDepthBias")) { _result = GXRenderStateSetSlopeScaledDepthBias(_handle, _description.slopeScaledDepthBias) && _result; }
    if (struct_exists(_description, "depthBiasClamp")) { _result = GXRenderStateSetDepthBiasClamp(_handle, _description.depthBiasClamp) && _result; }
    if (struct_exists(_description, "depthClip")) { _result = GXRenderStateSetDepthClip(_handle, _description.depthClip) && _result; }

    if (!_result)
    {
        __GXRenderStateDestroy(_handle);
        return -1;
    }

    return _handle;
}
