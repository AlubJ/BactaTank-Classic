// Feather disable all

/// Flat colour lines, for editor items: locators, capsules, the grid, bones.
function CalicoInterfaceWire() : CalicoInterface() constructor
{
    static _identity = matrix_build_identity();
    static _white = [1, 1, 1, 1];
    
    __Compile(StashFileGet("shader.wireframe"), "CalicoWire");
    
    __format = GXPrimitiveFormat(false);
    __state = GXRenderStateCreate({ base: GX_RENDERSTATE_ALPHA, depthWrite: true, name: "CalicoWire" });
    
    static SetFrame = function(_frame)
    {
        GXShaderSetUniform(__shader, "fViewProjection", _frame.viewProjection);
    }
    
    static DrawItem = function(_item)
    {
        GXShaderSetUniform(__shader, "dWorld", _item[$ "matrix"] ?? _identity);
        GXShaderSetUniform(__shader, "dColor", _item[$ "color"] ?? _white);
        GXShaderSetRenderState(__shader, (_item[$ "overlay"] ?? false) ? GX_RENDERSTATE_OVERLAY : __state);
        
        var _format = _item[$ "format"] ?? __format;
        var _primitive = _item[$ "primitive"] ?? GX_PRIMITIVE_LINE_LIST;
        var _indexBuffer = _item[$ "indexBuffer"] ?? -1;
        
        if (_indexBuffer != -1)
        {
            GXDrawIndexed(__shader, _format, _item.vertexBuffer, _indexBuffer, _primitive);
        }
        else
        {
            GXDraw(__shader, _format, _item.vertexBuffer, _primitive);
        }
    }
    
    static Destroy = function()
    {
        __Destroy();
        
        if (GXRenderStateExists(__state))
        {
            GXRenderStateDestroy(__state);
        }
    }
}
