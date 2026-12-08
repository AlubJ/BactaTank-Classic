// Feather disable all

function __CalicoSystem()
{
    static _system = undefined;
    if (_system != undefined) return _system;
    
    _system = {  };
    with (_system)
    {
        __owners = {  };
        __nextOwner = 0;
        
        // Quad
        __quadFormat = GXVertexFormatCreate({
            elements: [
                { semantic: GX_SEMANTIC_POSITION, type: GX_VERTEX_FLOAT2 },
                { semantic: GX_SEMANTIC_TEXCOORD, index: 0, type: GX_VERTEX_FLOAT2 },
            ]
        }, "CalicoQuad");
        
        var _quad = buffer_create(64, buffer_fixed, 1);
        var _corners = [0, 0, 1, 0, 0, 1, 1, 1];
        
        var _c = 0;
        repeat (4)
        {
            var _x = _corners[_c * 2];
            var _y = _corners[_c * 2 + 1];
            
            buffer_write(_quad, buffer_f32, _x);
            buffer_write(_quad, buffer_f32, _y);
            buffer_write(_quad, buffer_f32, _x);
            buffer_write(_quad, buffer_f32, _y);
    
            _c++;
        }
        
        __quad = GXVertexBufferCreate(_quad, 0, 64, __quadFormat, 0, true, "CalicoQuad");
        buffer_delete(_quad);
        
        __previewFormat = GXVertexFormatCreate({
            elements: [
                { semantic: GX_SEMANTIC_POSITION, type: GX_VERTEX_FLOAT3 },
                { semantic: GX_SEMANTIC_NORMAL, type: GX_VERTEX_FLOAT4 },
                { semantic: GX_SEMANTIC_TANGENT, type: GX_VERTEX_FLOAT4 },
                { semantic: GX_SEMANTIC_BINORMAL, type: GX_VERTEX_FLOAT4 },
                { semantic: GX_SEMANTIC_COLOR, index: 0, type: GX_VERTEX_FLOAT4 },
                { semantic: GX_SEMANTIC_COLOR, index: 1, type: GX_VERTEX_FLOAT4 },
                { semantic: GX_SEMANTIC_TEXCOORD, index: 0, type: GX_VERTEX_FLOAT2 },
                { semantic: GX_SEMANTIC_TEXCOORD, index: 1, type: GX_VERTEX_FLOAT2 },
                { semantic: GX_SEMANTIC_TEXCOORD, index: 2, type: GX_VERTEX_FLOAT2 },
                { semantic: GX_SEMANTIC_TEXCOORD, index: 3, type: GX_VERTEX_FLOAT2 },
                { semantic: GX_SEMANTIC_BLENDWEIGHT, type: GX_VERTEX_FLOAT4 },
                { semantic: GX_SEMANTIC_BLENDINDICES, type: GX_VERTEX_FLOAT4 },
            ]
        }, "CalicoPreview");
        
        __previewAttributes = [
            ["position", 3], ["normal", 4], ["tangent", 4], ["binormal", 4],
            ["color0", 4], ["color1", 4],
            ["uv0", 2], ["uv1", 2], ["uv2", 2], ["uv3", 2],
            ["blendWeights", 4], ["blendIndices", 4],
        ];
        
        __interfaces = {  };
        __interfaces[$ CALICO_INTERFACE_WIRE] = new CalicoInterfaceWire();
        __interfaces[$ CALICO_INTERFACE_SOLID] = new CalicoInterfaceSolid();
        __interfaces[$ CALICO_INTERFACE_MATERIAL] = new CalicoInterfaceMaterial();
        __interfaces[$ CALICO_INTERFACE_TEXTURE] = new CalicoInterfaceTexture();
        __interfaces[$ CALICO_INTERFACE_SCREEN] = new CalicoInterfaceScreen();
        
        __shapeWeights = [  ];
        __shapeRevision = 0;
        __pose = undefined;
        __poseRevision = 0;
        
        __primitives = {  };
        __primitives[$ CALICO_PRIMITIVE_GRID] = GXPrimitiveGridWire(GX_AXIS_Y, 2, 0.1, "CalicoGrid");
        __primitives[$ CALICO_PRIMITIVE_CURSOR] = GXPrimitiveCursorWire("CalicoCursor");
        __primitives[$ CALICO_PRIMITIVE_CUBE_WIRE] = GXPrimitiveCubeWire("CalicoCubeWire");
        __primitives[$ CALICO_PRIMITIVE_CUBE_SOLID] = GXPrimitiveCubeSolid("CalicoCubeSolid");
        __primitives[$ CALICO_PRIMITIVE_SPHERE_WIRE] = GXPrimitiveSphereWire(24, 12, "CalicoSphereWire");
        __primitives[$ CALICO_PRIMITIVE_SPHERE_SOLID] = GXPrimitiveSphereSolid(24, 12, "CalicoSphereSolid");
        
        // Fallback textures
        var _white = buffer_create(4, buffer_fixed, 1);
        buffer_write(_white, buffer_u32, 0xFFFFFFFF);
        __whiteTexture = GXTextureCreate(_white, 0, 4, { format: GX_TEXTURE_FORMAT_RGBA8, width: 1, height: 1, freeze: true, name: "CalicoWhite" });
        buffer_delete(_white);
        
        var _black = buffer_create(4, buffer_fixed, 1);
        buffer_write(_black, buffer_u32, 0xFF000000);
        __blackTexture = GXTextureCreate(_black, 0, 4, { format: GX_TEXTURE_FORMAT_RGBA8, width: 1, height: 1, freeze: true, name: "CalicoWhite" });
        buffer_delete(_black);
        
        var _cubemapTexture = buffer_create(24, buffer_fixed, 1);
        repeat (6)
        {
            buffer_write(_black, buffer_u32, 0xFF000000);
        }
        __blackCubeTexture = GXTextureCreate(_black, 0, 24, { format: GX_TEXTURE_FORMAT_RGBA8, width: 1, height: 1, cube: true, freeze: true, name: "CalicoBlackCube" });
        buffer_delete(_black);
        
        __previewSphere = undefined;
        
        __materialStates = {  };
        __materialSamplers = {  };
        __materialStateOwner = {  };
    }
    
    return _system;
}
