#pragma pack_matrix(row_major)

cbuffer Frame : register(b0)
{
    float4x4 fViewProjection;
    float3 fLightDirection;
    float fFramePadding;
};

cbuffer Draw : register(b1)
{
    float4x4 dWorld;
    float4 dColor;
};

struct VertexInput
{
    float3 position : POSITION;
    float3 normal   : NORMAL;
};

struct VertexOutput
{
    float4 position : SV_Position;
    float3 normal   : TEXCOORD0;
};

VertexOutput VertexMain(VertexInput _input)
{
    VertexOutput _output;
    _output.position = mul(mul(float4(_input.position, 1.0), dWorld), fViewProjection);
    _output.normal = mul(float4(_input.normal, 0.0), dWorld).xyz;
    return _output;
}

float4 PixelMain(VertexOutput _input) : SV_Target
{
    float _light = saturate(dot(normalize(_input.normal), -fLightDirection)) * 0.7 + 0.3;
    return float4(dColor.rgb * _light, dColor.a);
}