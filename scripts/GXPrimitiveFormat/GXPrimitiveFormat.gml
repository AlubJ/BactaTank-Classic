// Feather disable all

function GXPrimitiveFormat(_solid = true)
{
    var _formats = __GXPrimitiveFormats();
    
    if (_solid)
    {
        if (_formats.solid == -1)
        {
            _formats.solid = GXVertexFormatCreate({
                elements: [
                    { semantic: GX_SEMANTIC_POSITION, type: GX_VERTEX_FLOAT3 },
                    { semantic: GX_SEMANTIC_NORMAL, type: GX_VERTEX_FLOAT3 },
                    { semantic: GX_SEMANTIC_TEXCOORD, type: GX_VERTEX_FLOAT2 }
                ]
            }, "GXPrimitiveSolid");
        }
        
        return _formats.solid;
    }
    
    if (_formats.wire == -1)
    {
        _formats.wire = GXVertexFormatCreate({
            elements: [
                { semantic: GX_SEMANTIC_POSITION, type: GX_VERTEX_FLOAT3 }
            ]
        }, "GXPrimitiveWire");
    }
    
    return _formats.wire;
}