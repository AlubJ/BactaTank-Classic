#pragma pack_matrix(row_major)

// Stage values
static const int DISABLE = 0;

static const int COMBINE_OVER = 1;
static const int COMBINE_ADD = 2;
static const int COMBINE_SUBTRACT = 3;
static const int COMBINE_MULTIPLY = 4;
static const int COMBINE_BASE = 5;

static const int LIGHTING_PHONG = 1;
static const int LIGHTING_GOOCH = 2;
static const int LIGHTING_ENVMAP = 3;
static const int LIGHTING_ANISO = 4;
static const int LIGHTING_LAMBERT = 6;

static const int SURFACE_SMOOTH = 0;
static const int SURFACE_NORMAL_MAP = 1;
static const int SURFACE_PARALLAX_MAP = 2;

static const int REFLECTIVITY_COLOR = 1;
static const int REFLECTIVITY_MAP = 2;

static const int ENVMAP_CUBE = 1;
static const int PS2_SHINEMAP = 3;

static const int ALPHA_TEST_GREATER = 1;
static const int ALPHA_TEST_GREATER_EQUAL = 2;

static const float SCROLL_LINEAR = 2.0;
static const float SCROLL_SINE = 3.0;
static const float SCROLL_COSINE = 4.0;

static const float PI = 3.14159265;

cbuffer Frame : register(b0)
{
    float4x4 viewProjection;
    float4x4 view;
    float4x4 shineMatrix;
    float time;
    float3 framePadding;
    float4 colorFactor;
    float4 tint;            // kTint, applied to colour set 0 in the vertex shader
    float4 sceneAmbient;
    float4 lightDir0;       // xyz = eye space direction to the light, w = diffuse intensity
    float4 lightDir1;
    float4 lightDir2;
    float4 lightColor0;     // rgb = color, a = specular intensity
    float4 lightColor1;
    float4 lightColor2;
    float ignoreVertexColor;
};

cbuffer Draw : register(b1)
{
    float4x4 world;
    float4 drawOptions;     // x = blend shapes
    float4x4 skinMatrices[8];
};

cbuffer Material : register(b2)
{
    float4 stages;          // x lighting, y reflectivity, z fresnel, w prelight fx
    float4 combineOps;      // per layer, -1 = inactive
    float4 layerTextured;   // per layer, 1 = sample the layer texture
    float4 layerUVSets;     // per layer, 0-3
    float4 layerAlpha;      // per layer, 1 = alpha from color set 1
    float4 options;         // x color set 0, y specular uv set, z aniso flip, w envmap stage
    float4 surface;         // x surface type, y swizzle normal maps, z surface uv set, w bitangent flip
    float4 surfaceParams;   // x normal strength, y detail strength, z parallax scale, w parallax bias
    float4 surface2;        // x second surface type, y second specular (0 none, 1 color, 2 map)
    float4 surfaceParams2;  // x kNormal2
    float4 specular2Color;
    float4 alpha;           // x alpha test, y reference 0-1, z blended
    float4 envmapParams;    // x lighting factor, y strength, z alpha HDR
    float4 materialColor;
    float4 layerDiffuse0;
    float4 layerDiffuse1;
    float4 layerDiffuse2;
    float4 layerDiffuse3;
    float4 layerOpacities;
    float4 specularParams;  // x cos power, y specular, z fresnel base, w fresnel power
    float4 specularColor;
    float4 ambientColor;
    float4 incandescentGlow;
    float4 goochParams;     // x rim size, y rim intensity
    float4 scrollEnable;
    float4 scrollType01;
    float4 scrollType23;
    float4 scroll0;
    float4 scroll1;
    float4 scroll2;
    float4 scroll3;
    float4 blendMode;       // x 1 = format 4 layer blending
    float4 diffenv;         // x DIFFUSE_ENV, y DIFFUSE_ENV_SPECULAR, z DIFFUSE_ENV_FRESNEL
    float4 diffenvParams;   // x kEnvLightIntensity, y kEnvLightSpecular, z kEnvFresnel, w kEnvFresnelPower
};

cbuffer Shapes : register(b3)
{
    float4 shapeDeltas[4096];   // xyz = merged position delta per vertex
};

Texture2D layer0Texture;
Texture2D layer1Texture;
Texture2D layer2Texture;
Texture2D layer3Texture;
Texture2D specularTexture;
Texture2D surfaceTexture;
TextureCube envmapTexture;
TextureCube diffenvTexture;
Texture2D shineTexture;
Texture2D surface2Texture;
Texture2D specular2Texture;
SamplerState materialSampler;
SamplerState layerSampler;
SamplerState clampSampler;

struct VertexInput
{
    float3 position     : POSITION;
    float4 normal       : NORMAL;
    float4 tangent      : TANGENT;
    float4 binormal     : BINORMAL;
    float4 color0       : COLOR0;
    float4 color1       : COLOR1;
    float2 uv0          : TEXCOORD0;
    float2 uv1          : TEXCOORD1;
    float2 uv2          : TEXCOORD2;
    float2 uv3          : TEXCOORD3;
    float4 blendWeights : BLENDWEIGHT;
    float4 blendIndices : BLENDINDICES;
};

struct VertexOutput
{
    float4 position    : SV_Position;
    float3 eyePosition : TEXCOORD0;
    float3 normal      : TEXCOORD1;
    float3 tangent     : TEXCOORD2;
    float3 bitangent   : TEXCOORD3;
    float4 color0      : TEXCOORD4;
    float4 color1      : TEXCOORD5;
    float4 uv01        : TEXCOORD6;
    float4 uv23        : TEXCOORD7;
    float2 shineCoord  : TEXCOORD8;
};

struct Fragment
{
    float3 nativeNormal;
    float3 normal;
    float3 tangent;
    float3 bitangent;
    float3 incident;
    float4 color0;
    float4 color1;
    float2 uv[4];
    float2 stOffset;
    float blend2;
};

//__________________________________________________________________________________________________
// Scrolling

float ScrollAxis(float _type, float _speed, float _amplitude)
{
    float _phase = frac(time * _speed);
    
    if (_type == SCROLL_LINEAR)
    {
        return _phase;
    }
    else if (_type == SCROLL_SINE)
    {
        return sin(_phase * 2.0 * PI) * _amplitude;
    }
    else if (_type == SCROLL_COSINE)
    {
        return cos(_phase * 2.0 * PI) * _amplitude;
    }
    
    return 0.0;
}

float2 ScrollOffset(float4 _scroll, float2 _type, float _enabled)
{
    return float2(ScrollAxis(_type.x, _scroll.x, _scroll.z), ScrollAxis(_type.y, _scroll.y, _scroll.w)) * _enabled;
}

//__________________________________________________________________________________________________
// Vertex

float3 ToEye(float3 _vector)
{
    return mul(mul(float4(_vector, 0.0), world), view).xyz;
}

float4x4 SkinMatrix(float4 _indices, float4 _weights)
{
    int3 _slots = clamp((int3)_indices.xyz, 0, 7);
    float _third = 1.0 - _weights.x - _weights.y;
    
    return skinMatrices[_slots.x] * _weights.x + skinMatrices[_slots.y] * _weights.y + skinMatrices[_slots.z] * _third;
}

VertexOutput VertexMain(VertexInput _input, uint _vertexId : SV_VertexID)
{
    VertexOutput _output;
    
    float3 _position = _input.position;
    float3 _normalIn = _input.normal.xyz;
    float3 _tangentIn = _input.tangent.xyz;
    
    if (drawOptions.x > 0.5 && _vertexId < 4096)
    {
        _position += shapeDeltas[_vertexId].xyz;
    }
    
    if (drawOptions.y > 0.5)
    {
        float4x4 _skin = SkinMatrix(_input.blendIndices, _input.blendWeights);
        
        _position = mul(float4(_position, 1.0), _skin).xyz;
        _normalIn = mul(_normalIn, (float3x3)_skin);
        _tangentIn = mul(_tangentIn, (float3x3)_skin);
    }
    
    float4 _world = mul(float4(_position, 1.0), world);
    float3 _worldNormal = normalize(mul(_normalIn, (float3x3)world));
    
    _output.position = mul(_world, viewProjection);
    _output.eyePosition = mul(_world, view).xyz;
    _output.color0 = saturate(_input.color0 * tint);
    _output.color1 = _input.color1;
    _output.uv01 = float4(_input.uv0 + ScrollOffset(scroll0, scrollType01.xy, scrollEnable.x), _input.uv1 + ScrollOffset(scroll1, scrollType01.zw, scrollEnable.y));
    _output.uv23 = float4(_input.uv2 + ScrollOffset(scroll2, scrollType23.xy, scrollEnable.z), _input.uv3 + ScrollOffset(scroll3, scrollType23.zw, scrollEnable.w));
    _output.shineCoord = mul(float4(_worldNormal, 1.0), shineMatrix).xy;
    
    float _flip = surface.w;
    float3 _normal = ToEye(_normalIn);
    float3 _tangent = ToEye(_flip * -_tangentIn);
    
    _output.normal = _normal;
    _output.tangent = _tangent;
    _output.bitangent = _flip * cross(_tangent, _normal);
    
    return _output;
}

//__________________________________________________________________________________________________
// Helpers

float4 LightDir(int _index)
{
    if (_index == 0)
    {
        return lightDir0;
    }
    else if (_index == 1)
    {
        return lightDir1;
    }
    
    return lightDir2;
}

float4 LightColor(int _index)
{
    if (_index == 0)
    {
        return lightColor0;
    }
    else if (_index == 1)
    {
        return lightColor1;
    }
    
    return lightColor2;
}

float4 LayerDiffuse(int _layer)
{
    if (_layer == 0)
    {
        return layerDiffuse0;
    }
    else if (_layer == 1)
    {
        return layerDiffuse1;
    }
    else if (_layer == 2)
    {
        return layerDiffuse2;
    }
    
    return layerDiffuse3;
}

float4 SampleLayer(int _layer, float2 _uv)
{
    if (_layer == 0)
    {
        return layer0Texture.Sample(layerSampler, _uv);
    }
    else if (_layer == 1)
    {
        return layer1Texture.Sample(layerSampler, _uv);
    }
    else if (_layer == 2)
    {
        return layer2Texture.Sample(layerSampler, _uv);
    }
    
    return layer3Texture.Sample(layerSampler, _uv);
}

// fs_ldotnN
float LdotN(Fragment _f, int _index)
{
    float4 _light = LightDir(_index);
    return max(0.0, dot(_light.xyz, _f.normal)) * _light.w;
}

// fs_layerN_alpha, layers 1-3 take alpha from color set 1s r, g and b
float LayerAlpha(Fragment _f, int _layer)
{
    if (layerAlpha[_layer] == 0.0)
    {
        return 1.0;
    }
    
    if (_layer == 1)
    {
        return _f.color1.r;
    }
    else if (_layer == 2)
    {
        return _f.color1.g;
    }
    
    return _f.color1.b;
}

// fs_layer0_color
float4 Layer0Color(Fragment _f, int _lighting)
{
    if (options.x != 0.0)
    {
        float4 _color = _f.color0 * colorFactor;
        
        if (ignoreVertexColor == 1.0)
        {
            _color.rgb = colorFactor.rgb;
        }
        
        return _color;
    }
    
    return (_lighting == DISABLE) ? colorFactor : float4(1.0, 1.0, 1.0, 1.0);
}

float Blend2(Fragment _f)
{
    float _result = layerDiffuse1.a * LayerAlpha(_f, 1);
    
    if (layerTextured.y != 0.0)
    {
        _result *= SampleLayer(1, _f.uv[(int)layerUVSets.y]).a;
    }
    
    return _result;
}

//__________________________________________________________________________________________________
// Stages

float4 Combine(int _op, float4 _src, float4 _dst)
{
    if (_op == COMBINE_OVER)
    {
        return float4(_dst.rgb * (1.0 - _src.a) + _src.rgb * _src.a, 1.0 - ((1.0 - _dst.a) * (1.0 - _src.a)));
    }
    else if (_op == COMBINE_ADD)
    {
        return float4(_dst.rgb + _src.rgb * _src.a, _dst.a);
    }
    else if (_op == COMBINE_SUBTRACT)
    {
        return float4(_dst.rgb - _src.rgb * _src.a, _dst.a);
    }
    else if (_op == COMBINE_MULTIPLY)
    {
        return float4(_dst.rgb * (_src.rgb * _src.a + (1.0 - _src.a)), _dst.a);
    }
    
    return _dst;
}

float4 MultiLayerBlendingStage(Fragment _f, float4 _layer0Color, int _lighting)
{
    float4 _base = _layer0Color;
    
    // PRELIGHT_FX without a lightmap
    if (stages.w != 0.0)
    {
        _base = float4(1.0, 1.0, 1.0, _layer0Color.a);
    }
    
    float4 _surface;
    
    if (layerTextured.x == 0.0)
    {
        // LAYER0_DIFFUSEENABLE
        // lij1+ uses the layer blend color for an untextured material, tcs uses the material color.
        // since we're basing this off of the version of the NU20, this will sometimes be inaccurate
        // but whatevs.
        float4 _diffuse = float4(materialColor.rgb, layerDiffuse0.a);
        _surface = (_lighting == DISABLE) ? _base : _diffuse * _base;
        _surface.a *= layerOpacities.x;
    }
    else
    {
        _surface = SampleLayer(0, _f.uv[(int)layerUVSets.x] + _f.stOffset);
        _surface.a *= layerDiffuse0.a * layerOpacities.x;
        _surface *= _base;
    }
    
    [unroll]
    for (int _layer = 1; _layer < 4; _layer++)
    {
        int _op = (int)combineOps[_layer];
        
        if (_op >= 0)
        {
            float4 _diffuse = LayerDiffuse(_layer);
            float4 _color = _diffuse;
            
            if (layerTextured[_layer] != 0.0)
            {
                _color = SampleLayer(_layer, _f.uv[(int)layerUVSets[_layer]] + _f.stOffset);
                _color.a *= _diffuse.a;
            }
            
            _color.rgb *= _base.rgb;
            _color.a *= LayerAlpha(_f, _layer) * layerOpacities[_layer];
            _surface = Combine(_op, _color, _surface);
        }
    }
    
    return _surface;
}

float4 MultiLayerBlendingStageV4(Fragment _f, float4 _layer0Color, int _lighting)
{
    float4 _surface;
    
    if (layerTextured.x == 0.0)
    {
        _surface = (_lighting == DISABLE || stages.w != 0.0) ? float4(1.0, 1.0, 1.0, layerDiffuse0.a) : layerDiffuse0;
    }
    else
    {
        _surface = SampleLayer(0, _f.uv[(int)layerUVSets.x] + _f.stOffset) * layerDiffuse0;
    }
    
    _surface.a *= layerOpacities.x;
    
    [unroll]
    for (int _layer = 1; _layer < 4; _layer++)
    {
        int _op = (int)combineOps[_layer];
        
        if (_op >= 0)
        {
            float4 _diffuse = LayerDiffuse(_layer);
            float4 _color = _diffuse;
            
            if (layerTextured[_layer] != 0.0)
            {
                _color = SampleLayer(_layer, _f.uv[(int)layerUVSets[_layer]] + _f.stOffset);
                _color.a *= _diffuse.a;
            }
            
            _color.a *= LayerAlpha(_f, _layer) * layerOpacities[_layer];
            _surface = Combine(_op, _color, _surface);
        }
    }
    
    if (stages.w != 0.0)
    {
        _surface.a *= _layer0Color.a;
    }
    else
    {
        _surface *= _layer0Color;
    }
    
    return _surface;
}

float4 ReflectivityStage(Fragment _f)
{
    float4 _result;
    
    if ((int)stages.y == REFLECTIVITY_MAP)
    {
        _result = specularTexture.Sample(materialSampler, _f.uv[(int)options.y] + _f.stOffset);
    }
    else
    {
        _result = float4(specularColor.rgb, 1.0);
    }
    
    // stage 2
    int _specular2 = (int)surface2.y;
    
    if (_specular2 != 0)
    {
        float4 _result2 = float4(specular2Color.rgb, 1.0);
        
        if (_specular2 == REFLECTIVITY_MAP)
        {
            _result2 = specular2Texture.Sample(materialSampler, _f.uv[(int)layerUVSets.y] + _f.stOffset);
        }
        
        _result = lerp(_result, _result2, _f.blend2);
    }
    
    return _result;
}

float FresnelStage(Fragment _f)
{
    return lerp(specularParams.z, 1.0, pow(max(0.0, 1.0 - dot(_f.normal, _f.incident)), specularParams.w));
}

float3 PhongSpecularStage(Fragment _f, float _prelitFactor)
{
    float3 _specular = float3(0.0, 0.0, 0.0);
    
    [unroll]
    for (int _i = 0; _i < 3; _i++)
    {
        float4 _light = LightDir(_i);
        float4 _color = LightColor(_i);
        float3 _reflected = reflect(-_light.xyz, _f.normal);
        
        _specular += _color.rgb * pow(max(0.0, dot(_f.incident, _reflected)), specularParams.x) * _color.a;
    }
    
    if (stages.w != 0.0)
    {
        _specular *= _prelitFactor;
    }
    
    return _specular * specularParams.y;
}

//__________________________________________________________________________________________________
// Surface normal, func_fs_computeSurfaceNormal and func_fs_computeNormal (FROM_SURFACE_NORMAL)

float4 SampleSurfaceNormal(Texture2D _texture, float2 _uv)
{
    float4 _texel = _texture.Sample(materialSampler, _uv);
    return ((surface.y != 0.0) ? _texel.agbr : _texel) * 2.0 - 1.0;
}

float3 SurfaceNormal(inout Fragment _f)
{
    int _type = (int)surface.x;
    int _type2 = (int)surface2.x;
    float2 _uv = _f.uv[(int)surface.z];
    float2 _uv2 = _f.uv[(int)layerUVSets.y];
    
    float2 _incident = float2(dot(_f.tangent, _f.incident), -dot(_f.bitangent, _f.incident));
    float4 _sample;
    
    if (_type == SURFACE_PARALLAX_MAP)
    {
        // Swizzle
        float _height = surfaceTexture.Sample(materialSampler, _uv).r;
        _f.stOffset = (2.0 * (_height - 0.5) + surfaceParams.w) * surfaceParams.x * surfaceParams.z * _incident;
        _sample = surfaceTexture.Sample(materialSampler, _uv + _f.stOffset).agbr * 2.0 - 1.0;
    }
    else
    {
        _sample = SampleSurfaceNormal(surfaceTexture, _uv);
    }
    
    _sample.xy *= surfaceParams.x;
    
    if (_type2 != SURFACE_SMOOTH)
    {
        float4 _sample2;
        
        if (_type2 == SURFACE_PARALLAX_MAP)
        {
            float _height2 = surface2Texture.Sample(materialSampler, _uv2).r;
            float2 _offset2 = (2.0 * (_height2 - 0.5) + surfaceParams.w) * surfaceParams2.x * surfaceParams.z * _incident;
            
            _sample2 = surface2Texture.Sample(materialSampler, _uv2 + _offset2).agbr * 2.0 - 1.0;
            _f.stOffset = lerp(_f.stOffset, _offset2, _f.blend2);
        }
        else
        {
            _sample2 = SampleSurfaceNormal(surface2Texture, _uv2);
        }
        
        _sample2.xy *= surfaceParams2.x;
        _sample.xyz = lerp(_sample.xyz, _sample2.xyz, _f.blend2);
    }
    
    _sample.xyz = normalize(_sample.xyz);
    
    return normalize(_sample.x * _f.tangent + _sample.y * _f.bitangent + _sample.z * _f.nativeNormal);
}

void LightingStage(Fragment _f, int _lighting, float4 _layer0Color, out float3 _diffuse, out float3 _specular)
{
    _diffuse = float3(0.0, 0.0, 0.0);
    _specular = float3(0.0, 0.0, 0.0);
    
    bool _prelight = (stages.w != 0.0);
    float _prelitFactor = dot(_layer0Color.rgb, float3(0.30, 0.59, 0.11));
    
    if (_lighting == DISABLE)
    {
        _diffuse = float3(1.0, 1.0, 1.0);
    }
    
    if (_lighting == LIGHTING_LAMBERT || _lighting == LIGHTING_PHONG)
    {
        if (_prelight)
        {
            _diffuse = float3(1.0, 1.0, 1.0);
        }
        else
        {
            [unroll]
            for (int _i = 0; _i < 3; _i++)
            {
                _diffuse += LdotN(_f, _i) * LightColor(_i).rgb;
            }
        }
    }
    
    if (_lighting == LIGHTING_PHONG)
    {
        _specular += PhongSpecularStage(_f, _prelitFactor);
    }
    
    if (_lighting == LIGHTING_ANISO)
    {
        float3 _basis = (options.z != 0.0) ? cross(_f.tangent, _f.normal) : cross(_f.bitangent, _f.normal);
        float _vdotb = dot(_f.incident, _basis);
        float _vbf = sqrt(max(0.0, 1.0 - _vdotb * _vdotb));
        
        [unroll]
        for (int _i = 0; _i < 3; _i++)
        {
            float4 _light = LightDir(_i);
            float4 _color = LightColor(_i);
            float _ldotn = LdotN(_f, _i);
            float _ldotb = dot(_light.xyz, _basis);
            float _ad = sqrt(max(0.0, 1.0 - _ldotb * _ldotb));
            float _strength = max(0.0, _ad * _vbf - (_ldotb * _vdotb));
            
            _diffuse += _color.rgb * _ad * _ldotn;
            _specular += _ldotn * _color.rgb * specularParams.y * pow(_strength, specularParams.x) * _color.a;
        }
        
        if (_prelight)
        {
            _specular *= _prelitFactor;
        }
    }
    
    if (_lighting == LIGHTING_GOOCH)
    {
        float _ndotl = dot(lightDir0.xyz, _f.normal) * 0.5 + 0.5;
        float _rim = dot(_f.incident, _f.normal) * (1.0 - goochParams.y) / goochParams.x + goochParams.y;
        _rim = clamp(_rim, 1.0, goochParams.y);
        
        _diffuse = float3(_ndotl * _rim, (1.0 - _ndotl) * _rim, 0.0);
        _specular = float3(0.0, 0.0, 0.0);
    }
    
    if (diffenv.x != 0.0)
    {
        _diffuse += diffenvTexture.Sample(clampSampler, mul((float3x3)view, _f.normal)).rgb * diffenvParams.x;
    }

    if (!_prelight && _lighting != DISABLE)
    {
        if (_lighting != LIGHTING_GOOCH)
        {
            _diffuse += ambientColor.rgb + sceneAmbient.rgb;
        }
        
        _diffuse = lerp(_diffuse, float3(1.0, 1.0, 1.0), incandescentGlow.rgb);
    }
}

float4 SurfaceShadingStage(float4 _surface, float4 _layer0Color, float3 _diffuse, float3 _specular, int _lighting)
{
    if (stages.w != 0.0)
    {
        return float4(_surface.rgb * _layer0Color.rgb + _specular, _surface.a);
    }
    
    if (_lighting == DISABLE)
    {
        return _surface;
    }
    
    if (_lighting == LIGHTING_GOOCH)
    {
        return float4(_surface.rgb * _diffuse.r + ambientColor.rgb * _diffuse.g + _specular, _surface.a);
    }
    
    return float4(_surface.rgb * _diffuse + _specular, _surface.a);
}

//__________________________________________________________________________________________________
// DIFFUSE_ENV_SPECULAR, the diffuse environment cube along the reflection (specularLightDE)

float3 DiffuseEnvSpecular(Fragment _f)
{
    if (diffenv.y == 0.0)
    {
        return float3(0.0, 0.0, 0.0);
    }
    
    float3 _reflection = -mul((float3x3)view, reflect(_f.incident, _f.normal));
    float3 _result = diffenvTexture.Sample(clampSampler, _reflection).rgb * diffenvParams.y;
    
    if (diffenv.z != 0.0)
    {
        _result *= lerp(diffenvParams.z, 1.0, pow(1.0 - abs(dot(_f.normal, _f.incident)), diffenvParams.w));
    }
    
    return _result;
}

//__________________________________________________________________________________________________
// Environment, envmapStage (PS 2.0+)

float3 EnvmapStage(Fragment _f, float3 _diffuse, float _fresnel, float2 _shineCoord)
{
    int _stage = (int)options.w;
    
    if (_stage == ENVMAP_CUBE)
    {
        // func_fs_computeWorldReflection, eye space back to world space for the cube lookup
        float3 _reflection = -mul((float3x3)view, reflect(_f.incident, _f.normal));
        float4 _texel = envmapTexture.Sample(clampSampler, _reflection);
        float3 _lighting = (1.0 - envmapParams.x) + _diffuse * envmapParams.x;
        
        // alpha simulated HDR
        _texel *= lerp(_texel.a * envmapParams.z, 1.0, _fresnel);
        
        return envmapParams.y * _texel.rgb * _lighting;
    }
    else if (_stage == PS2_SHINEMAP)
    {
        return shineTexture.Sample(clampSampler, _shineCoord).rgb * specularParams.y * _diffuse;
    }
    
    return float3(0.0, 0.0, 0.0);
}

//__________________________________________________________________________________________________
// Pixel

float4 PixelMain(VertexOutput _input) : SV_Target
{
    Fragment _f;
    _f.nativeNormal = normalize(_input.normal);
    _f.incident = normalize(-_input.eyePosition);
    _f.tangent = normalize(_input.tangent);
    _f.bitangent = normalize(_input.bitangent);
    _f.color0 = _input.color0;
    _f.color1 = _input.color1;
    _f.uv[0] = _input.uv01.xy;
    _f.uv[1] = _input.uv01.zw;
    _f.uv[2] = _input.uv23.xy;
    _f.uv[3] = _input.uv23.zw;
    _f.stOffset = float2(0.0, 0.0);
    _f.normal = _input.normal;
    _f.blend2 = 0.0;

    _f.blend2 = Blend2(_f);
    _f.normal = ((int)surface.x != SURFACE_SMOOTH) ? SurfaceNormal(_f) : _f.nativeNormal;
    
    int _lighting = (int)stages.x;
    float4 _layer0Color = Layer0Color(_f, _lighting);
    float4 _surface;
    
    if (blendMode.x != 0.0)
    {
        _surface = MultiLayerBlendingStageV4(_f, _layer0Color, _lighting);
    }
    else
    {
        _surface = MultiLayerBlendingStage(_f, _layer0Color, _lighting);
    }
    
    float _fresnel = 1.0;
    float4 _reflectivityNoFresnel = float4(1.0, 1.0, 1.0, 1.0);
    float4 _reflectivity = float4(1.0, 1.0, 1.0, 1.0);
    
    if (stages.z != 0.0)
    {
        _fresnel = FresnelStage(_f);
    }
    
    if (stages.y != 0.0)
    {
        _reflectivityNoFresnel = ReflectivityStage(_f);
        _reflectivity = _reflectivityNoFresnel * _fresnel;
    }
    
    float3 _diffuse;
    float3 _specular;
    LightingStage(_f, _lighting, _layer0Color, _diffuse, _specular);
    
    float4 _color = SurfaceShadingStage(_surface, _layer0Color, _diffuse, _specular * _reflectivity.rgb + DiffuseEnvSpecular(_f) * _reflectivityNoFresnel.rgb, _lighting);

    if ((int)options.w != DISABLE)
    {
        _color.rgb += _reflectivityNoFresnel.rgb * EnvmapStage(_f, _diffuse, _fresnel, _input.shineCoord);
    }
    
    int _alphaTest = (int)alpha.x;
    
    if (_alphaTest == ALPHA_TEST_GREATER)
    {
        clip((_color.a > alpha.y) ? 1.0 : -1.0);
    }
    else if (_alphaTest == ALPHA_TEST_GREATER_EQUAL)
    {
        clip((_color.a >= alpha.y) ? 1.0 : -1.0);
    }
    
    return float4(_color.rgb, (alpha.z != 0.0) ? _color.a : 1.0);
}