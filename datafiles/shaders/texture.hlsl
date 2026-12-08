cbuffer Draw : register(b0)
{
    float4 dRect;
    float2 dTargetSize;
    float dCheckerSize;
    float dDrawPadding;
    float4 dCheckerLight;
    float4 dCheckerDark;
    float4 dChannels;
    float dMode;        // 0 flat, 1 cube cross, 2 cube panorama
    float3 dModePadding;
};

Texture2D tPreviewTexture;
TextureCube tPreviewCube;
SamplerState sPreviewSampler;

static const float PI = 3.14159265;

struct VertexInput
{
    float2 position : POSITION;
    float2 uv       : TEXCOORD0;
};

struct VertexOutput
{
    float4 position : SV_Position;
    float2 uv       : TEXCOORD0;
};

VertexOutput VertexMain(VertexInput _input)
{
    float2 _pixel = dRect.xy + _input.position * dRect.zw;
    
    VertexOutput _output;
    _output.position = float4(_pixel.x / dTargetSize.x * 2.0 - 1.0, 1.0 - _pixel.y / dTargetSize.y * 2.0, 0.0, 1.0);
    _output.uv = _input.uv;
    return _output;
}

float3 CubeFaceDirection(int _face, float2 _st)
{
    float _u = _st.x * 2.0 - 1.0;
    float _v = _st.y * 2.0 - 1.0;
    
    float3 _direction = float3(-_u, -_v, -1.0);                 // -Z
    
    if (_face == 0) { _direction = float3(1.0, -_v, -_u); }     // +X
    if (_face == 1) { _direction = float3(-1.0, -_v, _u); }     // -X
    if (_face == 2) { _direction = float3(_u, 1.0, _v); }       // +Y
    if (_face == 3) { _direction = float3(_u, -1.0, -_v); }     // -Y
    if (_face == 4) { _direction = float3(_u, -_v, 1.0); }      // +Z
    
    return _direction;
}

int CrossFace(float2 _cell)
{
    int _face = -1;
    
    if (_cell.y == 1.0)
    {
        if (_cell.x == 0.0) { _face = 1; }
        if (_cell.x == 1.0) { _face = 4; }
        if (_cell.x == 2.0) { _face = 0; }
        if (_cell.x == 3.0) { _face = 5; }
    }
    else if (_cell.x == 1.0)
    {
        _face = (_cell.y == 0.0) ? 2 : 3;
    }
    
    return _face;
}

float3 PanoramaDirection(float2 _uv)
{
    float _longitude = (_uv.x - 0.5) * 2.0 * PI;
    float _latitude = (0.5 - _uv.y) * PI;
    
    return float3(cos(_latitude) * sin(_longitude), sin(_latitude), cos(_latitude) * cos(_longitude));
}

float4 PixelMain(VertexOutput _input) : SV_Target
{
    float2 _cell = floor(_input.position.xy / dCheckerSize);
    float3 _checker = (fmod(_cell.x + _cell.y, 2.0) < 1.0) ? dCheckerLight.rgb : dCheckerDark.rgb;
    
    float4 _texel;
    
    if (dMode < 0.5)
    {
        _texel = tPreviewTexture.Sample(sPreviewSampler, _input.uv);
    }
    else if (dMode < 1.5)
    {
        float2 _crossCell = min(floor(_input.uv * float2(4.0, 3.0)), float2(3.0, 2.0));
        int _face = CrossFace(_crossCell);
        
        if (_face < 0)
        {
            return float4(_checker, 1.0);
        }
        
        float2 _st = frac(_input.uv * float2(4.0, 3.0));
        _texel = tPreviewCube.SampleLevel(sPreviewSampler, CubeFaceDirection(_face, _st), 0.0);
    }
    else
    {
        _texel = tPreviewCube.SampleLevel(sPreviewSampler, PanoramaDirection(_input.uv), 0.0);
    }
    
    float3 _color = _texel.rgb * dChannels.rgb;
    float _alpha = lerp(1.0, _texel.a, dChannels.a);
    
    if (dot(dChannels.rgb, float3(1.0, 1.0, 1.0)) == 0.0)
    {
        _color = _texel.aaa;
        _alpha = 1.0;
    }
    
    return float4(lerp(_checker, _color, _alpha), 1.0);
}