// Feather disable all

function __BactaNU20MaterialBits()
{
    return {
        shaderFlags: new BactaBitfield("material.shaderFlags")
            .Flag("SURFACE_NORMAL_MAP", 0, "Normal map on the surface texture unless SURFACE_PARALLAX_MAP is set")
            .Flag("SURFACE_PARALLAX_MAP", 1, "Parallax map on the surface texture and overrides SURFACE_NORMAL_MAP")
            .Flag("FRESNEL", 2, "FRESNEL_STAGE only when reflectivity or refraction is active")
            .Flag("LIGHTING_PHONG", 3, "Phong instead of Lambert and also enables REFLECTIVITY_STAGE")
            .Flag("LIGHTING_ANISO", 4, "Anisotropic lighting and also enables REFLECTIVITY_STAGE")
            .Flag("ENVMAP_CUBE", 5, "Cube environment map")
            .Flag("LAYER1", 6, "Layer 1 enabled and needs layer1Blend != 0xFF")
            .Flag("LAYER2", 7, "Layer 2 enabled and needs layer2Blend != 0xFF")
            .Flag("LAYER3", 8, "Layer 3 enabled and needs layer3Blend != 0xFF")
            .Flag("WATER", 9, "VERTEX_TRANSFORM_WATER, REFRACTION_WATER")
            .Flag("REFRACTION", 10, "REFRACTION_STAGE")
            .Flag("PRELIT", 12, "Lighting stage disabled or PRELIGHT_FX when PRELIGHT_FX is also set")
            .Flag("VERTEX_FETCH_DISPLACEMENT", 13, "Vertex texture displacement NVIDIA + shader model 3 only")
            .Flag("VTF_SURFACE_NORMAL_MAP", 14, "Surface normal from a vertex texture and uses uvDetail")
            .Flag("PS2_SHINEMAP", 15, "Fake Phong highlight baked into shineTexture, environment stage only when ENVMAP_CUBE isn't set")
            .Flag("GLOW_OUTPUT", 16, "Writes to the glow render target")
            .Flag("LIGHTING_GOOCH", 17, "Gooch lighting")
            .Flag("PLANT2_OR_CARPAINT", 18, "VERTEX_TRANSFORM_PLANT2 with PLANT otherwise CAR_PAINT")
            .Flag("LIGHTING_ENVMAP", 19, "Environment map lighting")
            .Flag("SPECULAR2", 20, "REFLECTIVITY_STAGE2 second specular layer")
            .Flag("DAPPLE", 21, "Dapple")
            .Flag("PLANT", 22, "VERTEX_TRANSFORM_PLANT NVIDIA + shader model 3 only and needs vertexFormat PLANT_DATA")
            .Flag("LIGHTMAP_SMOOTH", 23, "With LIGHTMAP forces LIGHTMAP_SMOOTH instead of LIGHTMAP_DIRECTIONAL and blocks CAR_PAINT")
            .Flag("ANISO_FLIP", 25, "Flips the anisotropic direction")
            .Flag("EDGE_LIGHTING", 27, "Edge lighting")
            .Flag("FRACTAL", 28, "Fractal")
            .Flag("REFRACTED_GLASS", 29, "Glass vertex transform and refraction, SPECULAR_PHONG, cube envmap")
            .Flag("UNKNOWN_DEFINE_30", 30, "Defines the string at DAT_00755d68 and also forces the cube envmap")
            .Flag("LIGHTMAP", 31, "Has a lightmap, uses uvLightmap and PRELIGHT_FX when PRELIT is also set"),
        
        shaderFlags2: new BactaBitfield("material.shaderFlags2")
            .Flag("PLANT2", 0, "VERTEX_TRANSFORM_PLANT2 NVIDIA + shader model 3 only and needs vertexFormat PLANT_DATA")
            .Flag("UNKNOWN_DEFINE_1", 1, "Defines the string at DAT_007e9ed4 and needs vertexFormat PLANT_DATA")
            .Field("LIGHTMAP_UVSET_OVERRIDE", 2, 1, "Lightmap UV set on shader model 1 only, 0 = use uvLightmap. Was 2 bits wide, narrowed for DIFFUSE_ENV_SPECULAR")
            .Flag("DIFFUSE_ENV_SPECULAR", 3, "Unconfirmed, diffuse environment cube along the reflection scaled by diffenvP1, only on Narnia LIGHTING_ENVMAP materials")
            .Flag("DIFFUSE_ENV_FRESNEL", 4, "Unconfirmed, fresnel on DIFFUSE_ENV_SPECULAR with diffenvP2 as the base and diffenvP3 as the power"),
        
        inputDefines: new BactaBitfield("material.inputDefines")
            .Flag("SHADOW_ALPHA", 0, "Shadow pass samples layer 0 for alpha-tested shadows"),
        
        vertexFormat: new BactaBitfield("material.vertexFormat")
            .Flag("POSITION_F32", 0, "Always set")
            .Flag("POSITION_PACKED", 1, "Possibly packed position though unconfirmed, never shows up in game")
            .Flag("NORMAL_F32", 2, "Normal as 3 floats")
            .Flag("NORMAL_PACKED", 3, "Normal as snorm8 x4 (also 0x880000)")
            .Flag("TANGENT_F32", 4, "Tangent as 3 floats")
            .Flag("TANGENT_PACKED", 5, "Tangent as snorm8 x4 (also 0x1000000)")
            .Flag("BINORMAL_F32", 6, "Binormal as 3 floats")
            .Flag("BINORMAL_PACKED", 7, "Binormal as snorm8 x4 (also 0x2000000)")
            .Flag("COLOR0", 8, "Color set 0, LAYER0_COLORSET")
            .Field("COLOR1", 9, 2, "Color set 1 when not zero layers 1 to 4 uses the alpha from it")
            .Field("UV_MODE", 11, 3, "UV set count and packing")
            .Flag("BLEND_WEIGHTS_F32", 14, "Blend weights as 2 floats")
            .Flag("BLEND_WEIGHTS_PACKED", 15, "Blend weights as unorm8 x4")
            .Flag("BLEND_INDICES_F32", 16, "Blend indices as 3 floats, skinning")
            .Flag("BLEND_INDICES_PACKED", 17, "Blend indices as u8 x4, skinning")
            .Flag("RAW", 18, "VERTEX_RAW, no transform and no fog")
            .Flag("NORMAL_PACKED2", 19, "VERTEX_GROUP, also part of the packed normal mask")
            .Flag("ALPHA_CUTOUT", 20, "Forces alpha test on, alpha > 2/255, and skips the material's shader setup")
            .Flag("SEPARATE_PASS", 21, "Skips the material's shader")
            .Flag("MORPHS", 22, "Has morph targets, blocks the refracted glass skinning path")
            .Flag("PACKED_NORMAL3", 23, "Part of the packed normal mask")
            .Flag("TANGENT_PACKED2", 24, "FUNC_WATERCOEF = WATERCOEF_AMPLITUDE and also part of the packed tangent mask")
            .Flag("BINORMAL_PACKED2", 25, "Required for the plant transforms and also part of the packed binormal mask")
            .Flag("EXTRA", 26, "Two extra unorm8 x4 attributes, TEXCOORD6 and TEXCOORD7")
            .Flag("UV_HALF", 27, "UVs as half floats"),
        
        textureFlags: new BactaBitfield("material.textureFlags")
            .Flag("ENVMAP_GLOBAL_ALT", 3, "With the alternate global mode on, the environment cube comes from the second global cube")
            .Flag("ENVMAP_GLOBAL", 16, "Environment cube comes from the level instead of envmapTexture")
            .Flag("ENVMAP_GLOBAL2", 18, "Same as ENVMAP_GLOBAL, the game checks bit 16 and 18 together")
            .Flag("LIGHTMAP_SMOOTH", 23, "With LIGHTMAP, forces LIGHTMAP_SMOOTH, and blocks CAR_PAINT")
            .Flag("LIGHTMAP", 31, "Has a lightmap, LIGHTMAP_DIRECTIONAL unless LIGHTMAP_SMOOTH or a global is off"),
        
        flags: new BactaBitfield("material.flags")
            .Field("AFAIL", 0, 2, "Alpha test fail behavior") // afail
            .Flag("UV_MODE", 2, "uvmode") // uvmode
            .Flag("OT", 3, "ot") // ot
            .Flag("SHADE", 4, "Shading enabled") // shade
            .Flag("DATE", 5, "Destination alpha test enable") // date
            .Flag("DATM", 6, "Destination alpha test mode") // datm
            .Flag("TRACK_SKIN", 7, "trackskin") // trackskin
            .Flag("ONLY_2D", 8, "only2d") // only2d
            .Flag("FAST_BLEND", 9, "fastblend") // fastblend
            .Flag("SORT_PRIORITY", 10, "sortpri") // sortpri
            .Field("STENCIL_SHADOWS", 11, 2, "stencil_shadows") // stencil shadows
            .Flag("STICKY", 13, "sticky") // sticky????
            .Field("LAYERS", 14, 8, "mtl_layers"), // mtl_layers
        
        renderState: new BactaBitfield("material.renderState")
            .Field("BLEND", 0, 4, "Alpha blend: 0 opaque, 1 alpha blend, 2 additive, 3 darken by alpha, 10 opaque with cut-out, 13 depth only") // alpha
            .Field("FILTER", 4, 2, "Filter mode: Ignored on PC layer textures are always filtered linearly") // filter
            .Field("FX", 6, 2, "FX") // fx
            .Field("ADDRESS_U", 8, 2, "Layer texture U addressing: 0 wrap, 1 clamp, 2 mirror, 3 border") // utc
            .Field("ADDRESS_V", 10, 2, "Layer texture V addressing: 0 wrap, 1 clamp, 2 mirror, 3 border") //vtc
            .Field("CULL", 12, 2, "Cullmode: 0 back faces, 1 front faces, 2 none") // cull
            .Field("ZMODE", 14, 2, "Z write mode: 1 and 3 aren't drawn into the per-light shadow pass") // zmode
            .Field("LIGHTING", 16, 2, "lighting") // lighting
            .Flag("COLOR", 18, "color") // colour
            .Flag("ALPHA_WRITE", 19, "Writes framebuffer alpha and is used by the glow buffer") // fill
            .Field("ALPHA_TEST", 20, 3, "0-1 off, 5 alpha > ref, anything else alpha > 0")
            .Field("ALPHA_REF", 23, 8, "Alpha test reference, 0-255"),
    };
}