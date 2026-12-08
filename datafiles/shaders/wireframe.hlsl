#pragma pack_matrix(row_major)

cbuffer Frame : register(b0)
{
    float4x4 fViewProjection;
};

cbuffer Draw : register(b1)
{
    float4x4 dWorld;
    float4 dColor;
};

struct VertexInput
{
    float3 position : POSITION;
};

struct VertexOutput
{
    float4 position : SV_Position;
};

VertexOutput VertexMain(VertexInput _input)
{
    VertexOutput _output;
    _output.position = mul(mul(float4(_input.position, 1.0), dWorld), fViewProjection);
    return _output;
}

float4 PixelMain(VertexOutput _input) : SV_Target
{
    return dColor;
}