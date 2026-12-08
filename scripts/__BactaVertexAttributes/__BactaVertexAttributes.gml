// Feather disable all

function __BactaVertexAttributes()
{
    static _attributes = {
        position:     { width: 3, defaults: [0, 0, 0] },
        normal:       { width: 4, defaults: [0, 1, 0, 0] },
        tangent:      { width: 4, defaults: [1, 0, 0, 0] },
        binormal:     { width: 4, defaults: [0, 0, 1, 0] },
        color0:      { width: 4, defaults: [0.5, 0.5, 0.5, 1] },
        color1:      { width: 4, defaults: [1, 1, 1, 1] },
        uv0:          { width: 2, defaults: [0, 0] },
        uv1:          { width: 2, defaults: [0, 0] },
        uv2:          { width: 2, defaults: [0, 0] },
        uv3:          { width: 2, defaults: [0, 0] },
        blendWeights: { width: 4, defaults: [1, 0, 0, 1] },
        blendIndices: { width: 4, defaults: [0, 0, 0, 255] },
        extra0:       { width: 4, defaults: [0, 0, 0, 0] },
        extra1:       { width: 4, defaults: [0, 0, 0, 0] },
    };
    
    return _attributes;
}