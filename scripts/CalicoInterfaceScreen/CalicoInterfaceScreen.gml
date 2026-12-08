// Feather disable all

function CalicoInterfaceScreen() : CalicoInterface() constructor
{
    static _identity = matrix_build_identity();
    
    __Compile(StashFileGet("shader.screen"), "CalicoScreen");
    
    __format = GXVertexFormatCreate({
        elements: [
            { semantic: GX_SEMANTIC_POSITION, type: GX_VERTEX_FLOAT3 },
            { semantic: GX_SEMANTIC_TEXCOORD, index: 0, type: GX_VERTEX_FLOAT4 },
            { semantic: GX_SEMANTIC_TEXCOORD, index: 1, type: GX_VERTEX_FLOAT4 },
            { semantic: GX_SEMANTIC_COLOR, index: 0, type: GX_VERTEX_FLOAT4 },
        ]
    }, "CalicoScreen");
    
    __state = GXRenderStateCreate({ base: GX_RENDERSTATE_ALPHA, depthWrite: false, cull: GX_CULL_NONE, name: "CalicoScreen" });
    __overlayState = GXRenderStateCreate({ base: GX_RENDERSTATE_OVERLAY, cull: GX_CULL_NONE, name: "CalicoScreenOverlay" });
    
    static SetFrame = function(_frame)
    {
        GXShaderSetUniform(__shader, "fViewProjection", _frame.viewProjection);
        GXShaderSetUniform(__shader, "fViewportSize", _frame.viewportSize);
    }
    
    static DrawItem = function(_item)
    {
        GXShaderSetUniform(__shader, "dWorld", _item[$ "matrix"] ?? _identity);
        GXShaderSetRenderState(__shader, (_item[$ "overlay"] ?? false) ? __overlayState : __state);
        GXDraw(__shader, __format, _item.vertexBuffer, GX_PRIMITIVE_TRIANGLE_LIST);
    }
    
    static Destroy = function()
    {
        __Destroy();
        
        if (GXRenderStateExists(__state))
        {
            GXRenderStateDestroy(__state);
        }
        
        if (GXRenderStateExists(__overlayState))
        {
            GXRenderStateDestroy(__overlayState);
        }
        
        GXVertexFormatDestroy(__format);
    }
}