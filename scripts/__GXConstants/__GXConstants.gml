// Feather disable all

#macro GX_VERSION "0.0.1"
#macro GX_DATE "2026-10-06"

#macro GX_RUNNING_FROM_IDE (GM_build_type == "run")

// Vertex types
#macro GX_VERTEX_FLOAT1 "float1"
#macro GX_VERTEX_FLOAT2 "float2"
#macro GX_VERTEX_FLOAT3 "float3"
#macro GX_VERTEX_FLOAT4 "float4"
#macro GX_VERTEX_UINT1 "uint1"
#macro GX_VERTEX_UINT2 "uint2"
#macro GX_VERTEX_UINT3 "uint3"
#macro GX_VERTEX_UINT4 "uint4"
#macro GX_VERTEX_SINT1 "sint1"
#macro GX_VERTEX_SINT2 "sint2"
#macro GX_VERTEX_SINT3 "sint3"
#macro GX_VERTEX_SINT4 "sint4"
#macro GX_VERTEX_HALF2 "half2"
#macro GX_VERTEX_HALF4 "half4"
#macro GX_VERTEX_SHORT2 "short2"
#macro GX_VERTEX_SHORT4 "short4"
#macro GX_VERTEX_USHORT2 "ushort2"
#macro GX_VERTEX_USHORT4 "ushort4"
#macro GX_VERTEX_SNORM2S "snorm2s"
#macro GX_VERTEX_SNORM4S "snorm4s"
#macro GX_VERTEX_UNORM2S "unorm2s"
#macro GX_VERTEX_UNORM4S "unorm4s"
#macro GX_VERTEX_UNORM2 "unorm2"
#macro GX_VERTEX_UNORM4 "unorm4"
#macro GX_VERTEX_SNORM4 "snorm4"
#macro GX_VERTEX_UBYTE4 "ubyte4"
#macro GX_VERTEX_SBYTE4 "sbyte4"
#macro GX_VERTEX_BGRA4 "bgra4"

// Vertex semantics 
#macro GX_SEMANTIC_POSITION "POSITION"
#macro GX_SEMANTIC_NORMAL "NORMAL"
#macro GX_SEMANTIC_TANGENT "TANGENT"
#macro GX_SEMANTIC_BINORMAL "BINORMAL"
#macro GX_SEMANTIC_TEXCOORD "TEXCOORD"
#macro GX_SEMANTIC_COLOR "COLOR"
#macro GX_SEMANTIC_BLENDINDICES "BLENDINDICES"
#macro GX_SEMANTIC_BLENDWEIGHT "BLENDWEIGHT"

// Index buffer index sizes
#macro GX_INDEX_BUFFER_16 2
#macro GX_INDEX_BUFFER_32 4

// Primitive types
#macro GX_PRIMITIVE_POINT_LIST 1
#macro GX_PRIMITIVE_LINE_LIST 2
#macro GX_PRIMITIVE_LINE_STRIP 3
#macro GX_PRIMITIVE_TRIANGLE_LIST 4
#macro GX_PRIMITIVE_TRIANGLE_STRIP 5

// Texture formats
#macro GX_TEXTURE_FORMAT_BC1 "bc1"
#macro GX_TEXTURE_FORMAT_BC1SRGB "bc1srgb"
#macro GX_TEXTURE_FORMAT_BC2 "bc2"
#macro GX_TEXTURE_FORMAT_BC2SRGB "bc2srgb"
#macro GX_TEXTURE_FORMAT_BC3 "bc3"
#macro GX_TEXTURE_FORMAT_BC3SRGB "bc3srgb"
#macro GX_TEXTURE_FORMAT_BC4 "bc4"
#macro GX_TEXTURE_FORMAT_BC4S "bc4s"
#macro GX_TEXTURE_FORMAT_BC5 "bc5"
#macro GX_TEXTURE_FORMAT_BC5S "bc5s"
#macro GX_TEXTURE_FORMAT_BC6H "bc6h"
#macro GX_TEXTURE_FORMAT_BC6HS "bc6hs"
#macro GX_TEXTURE_FORMAT_BC7 "bc7"
#macro GX_TEXTURE_FORMAT_BC7SRGB "bc7srgb"
#macro GX_TEXTURE_FORMAT_RGBA8 "rgba8"
#macro GX_TEXTURE_FORMAT_RGBA8SRGB "rgba8srgb"
#macro GX_TEXTURE_FORMAT_RGBA8S "rgba8s"
#macro GX_TEXTURE_FORMAT_BGRA8 "bgra8"
#macro GX_TEXTURE_FORMAT_BGRA8SRGB "bgra8srgb"
#macro GX_TEXTURE_FORMAT_BGRX8 "bgrx8"
#macro GX_TEXTURE_FORMAT_RGB10A2 "rgb10a2"
#macro GX_TEXTURE_FORMAT_R8 "r8"
#macro GX_TEXTURE_FORMAT_RG8 "rg8"
#macro GX_TEXTURE_FORMAT_A8 "a8"
#macro GX_TEXTURE_FORMAT_R16 "r16"
#macro GX_TEXTURE_FORMAT_RG16 "rg16"
#macro GX_TEXTURE_FORMAT_RGBA16 "rgba16"
#macro GX_TEXTURE_FORMAT_R16F "r16f"
#macro GX_TEXTURE_FORMAT_RG16F "rg16f"
#macro GX_TEXTURE_FORMAT_RGBA16F "rgba16f"
#macro GX_TEXTURE_FORMAT_R32F "r32f"
#macro GX_TEXTURE_FORMAT_RG32F "rg32f"
#macro GX_TEXTURE_FORMAT_RGBA32F "rgba32f"
#macro GX_TEXTURE_FORMAT_B5G6R5 "b5g6r5"
#macro GX_TEXTURE_FORMAT_B5G5R5A1 "b5g5r5a1"
#macro GX_TEXTURE_FORMAT_B4G4R4A4 "b4g4r4a4"

// Texture dimensions
#macro GX_DIMENSION_1D 1
#macro GX_DIMENSION_2D 2
#macro GX_DIMENSION_3D 3

// Texture types
#macro GX_TEXTURE_TYPE_1D "1d"
#macro GX_TEXTURE_TYPE_1D_ARRAY "1darray"
#macro GX_TEXTURE_TYPE_2D "2d"
#macro GX_TEXTURE_TYPE_2D_ARRAY "2darray"
#macro GX_TEXTURE_TYPE_3D "3d"
#macro GX_TEXTURE_TYPE_CUBE "cube"
#macro GX_TEXTURE_TYPE_CUBE_ARRAY "cubearray"
#macro GX_TEXTURE_TYPE_OTHER "other"

// Uniform types
#macro GX_UNIFORM_FLOAT "float"
#macro GX_UNIFORM_INT "int"
#macro GX_UNIFORM_UINT "uint"
#macro GX_UNIFORM_BOOL "bool"
#macro GX_UNIFORM_OTHER "other"

// Samplers
#macro GX_SAMPLER_POINT_CLAMP 1
#macro GX_SAMPLER_POINT_WRAP 2
#macro GX_SAMPLER_LINEAR_CLAMP 3
#macro GX_SAMPLER_LINEAR_WRAP 4
#macro GX_SAMPLER_ANISOTROPIC_WRAP 5

// Sampler filters
#macro GX_FILTER_POINT "point"
#macro GX_FILTER_LINEAR "linear"
#macro GX_FILTER_ANISOTROPIC "anisotropic"
#macro GX_FILTER_MIXED "mixed"

// Sampler address modes
#macro GX_ADDRESS_WRAP "wrap"
#macro GX_ADDRESS_MIRROR "mirror"
#macro GX_ADDRESS_CLAMP "clamp"
#macro GX_ADDRESS_BORDER "border"
#macro GX_ADDRESS_MIRROR_ONCE "mirroronce"

// Comparison functions
#macro GX_COMPARISON_NONE "none"
#macro GX_COMPARISON_NEVER "never"
#macro GX_COMPARISON_LESS "less"
#macro GX_COMPARISON_EQUAL "equal"
#macro GX_COMPARISON_LESS_EQUAL "lessequal"
#macro GX_COMPARISON_GREATER "greater"
#macro GX_COMPARISON_NOT_EQUAL "notequal"
#macro GX_COMPARISON_GREATER_EQUAL "greaterequal"
#macro GX_COMPARISON_ALWAYS "always"

// LOD Max
#macro GX_LOD_UNLIMITED  34028234663852886

// Render states built in
#macro GX_RENDERSTATE_OPAQUE 1
#macro GX_RENDERSTATE_ALPHA 2
#macro GX_RENDERSTATE_ADDITIVE 3
#macro GX_RENDERSTATE_PREMULTIPLIED 4
#macro GX_RENDERSTATE_OVERLAY 5

// Blend factors
#macro GX_BLEND_ZERO "zero"
#macro GX_BLEND_ONE "one"
#macro GX_BLEND_SRC_COLOR "srccolor"
#macro GX_BLEND_INV_SRC_COLOR "invsrccolor"
#macro GX_BLEND_SRC_ALPHA "srcalpha"
#macro GX_BLEND_INV_SRC_ALPHA "invsrcalpha"
#macro GX_BLEND_DEST_ALPHA "destalpha"
#macro GX_BLEND_INV_DEST_ALPHA "invdestalpha"
#macro GX_BLEND_DEST_COLOR "destcolor"
#macro GX_BLEND_INV_DEST_COLOR "invdestcolor"
#macro GX_BLEND_SRC_ALPHA_SAT "srcalphasat"
#macro GX_BLEND_BLEND_FACTOR "blendfactor"
#macro GX_BLEND_INV_BLEND_FACTOR "invblendfactor"

// Blend operations
#macro GX_BLEND_OP_ADD "add"
#macro GX_BLEND_OP_SUBTRACT "subtract"
#macro GX_BLEND_OP_REV_SUBTRACT "revsubtract"
#macro GX_BLEND_OP_MIN "min"
#macro GX_BLEND_OP_MAX "max"

// Face culling
#macro GX_CULL_NONE "none"
#macro GX_CULL_FRONT "front"
#macro GX_CULL_BACK "back"

// Fill mode
#macro GX_FILL_WIREFRAME "wireframe"
#macro GX_FILL_SOLID "solid"

// Which winding order is the front face
#macro GX_FRONT_FACE_CW "cw"
#macro GX_FRONT_FACE_CCW "ccw"

// Colour channels for GXRenderStateSetWriteMask
#macro GX_MASK_RED 1
#macro GX_MASK_GREEN 2
#macro GX_MASK_BLUE 4
#macro GX_MASK_ALPHA 8
#macro GX_MASK_ALL 15

// Resource kinds for GXDebugList
#macro GX_RESOURCE_VERTEX_BUFFER "vertexbuffer"
#macro GX_RESOURCE_INDEX_BUFFER "indexbuffer"
#macro GX_RESOURCE_SHADER "shader"
#macro GX_RESOURCE_TEXTURE "texture"
#macro GX_RESOURCE_SAMPLER "sampler"
#macro GX_RESOURCE_VERTEX_FORMAT "vertexformat"
#macro GX_RESOURCE_RENDER_STATE "renderstate"

// For primitive building
#macro GX_AXIS_X 0
#macro GX_AXIS_Y 1
#macro GX_AXIS_Z 2