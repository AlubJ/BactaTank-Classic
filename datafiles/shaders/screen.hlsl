#pragma pack_matrix(row_major)

cbuffer Frame : register(b0)
{
    float4x4 fViewProjection;
    float2 fViewportSize;
};

cbuffer Draw : register(b1)
{
    float4x4 dWorld;
};

struct VertexInput
{
    float3 position : POSITION;
    float4 other : TEXCOORD0;   // xyz: the other end of a line, w: 0 line, 1 point
    float4 corner : TEXCOORD1;  // line: x side, y direction, z width; point: xy corner, z size
    float4 color : COLOR0;
};

struct VertexOutput
{
    float4 position : SV_Position;
    float3 corner : TEXCOORD0;  // xy corner, z 1 for points
    float4 color : COLOR0;
};

VertexOutput VertexMain(VertexInput _input)
{
    VertexOutput _output;
    
    float4 _clip = mul(mul(float4(_input.position, 1.0), dWorld), fViewProjection);
    float2 _offset;
    
    if (_input.other.w < 0.5)
    {
        float4 _otherClip = mul(mul(float4(_input.other.xyz, 1.0), dWorld), fViewProjection);
        
        if (_clip.w <= 0.0 || _otherClip.w <= 0.0)
        {
            _output.position = float4(0.0, 0.0, 2.0, 1.0);
            _output.corner = float3(0.0, 0.0, 0.0);
            _output.color = _input.color;
            return _output;
        }
        
        float2 _a = (_clip.xy / _clip.w) * fViewportSize * 0.5;
        float2 _b = (_otherClip.xy / _otherClip.w) * fViewportSize * 0.5;
        float2 _direction = _b - _a;
        float _length = length(_direction);
        
        _direction = (_length > 0.00001) ? (_direction / _length) * _input.corner.y : float2(1.0, 0.0);
        _offset = float2(-_direction.y, _direction.x) * _input.corner.x * _input.corner.z * 0.5;
    }
    else
    {
        if (_clip.w <= 0.0)
        {
            _output.position = float4(0.0, 0.0, 2.0, 1.0);
            _output.corner = float3(0.0, 0.0, 0.0);
            _output.color = _input.color;
            return _output;
        }
        
        _offset = _input.corner.xy * _input.corner.z * 0.5;
    }
    
    _clip.xy += _offset * 2.0 / fViewportSize * _clip.w;
    
    _output.position = _clip;
    _output.corner = float3(_input.corner.xy, _input.other.w);
    _output.color = _input.color;
    
    return _output;
}

float4 PixelMain(VertexOutput _input) : SV_Target
{
    if (_input.corner.z > 0.5 && dot(_input.corner.xy, _input.corner.xy) > 1.0)
    {
        discard;
    }
    
    return _input.color;
}