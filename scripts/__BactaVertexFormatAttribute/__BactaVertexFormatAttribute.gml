// Feather disable all

function __BactaVertexFormatAttributes()
{
    static _attributes = [
        [ BACTA_VERTEX_NORMAL,        0x0000008, 0x088000C ],
        [ BACTA_VERTEX_TANGENT,       0x0000020, 0x1000030 ],
        [ BACTA_VERTEX_COLOR0,        0x0000100, 0x0000100 ],
        [ BACTA_VERTEX_COLOR1,        0x0000200, 0x0000600 ],
        [ BACTA_VERTEX_BLEND_WEIGHTS, 0x0008000, 0x000C000 ],
        [ BACTA_VERTEX_BLEND_INDICES, 0x0020000, 0x0030000 ],
        [ BACTA_VERTEX_MORPHS,        0x0400000, 0x0400000 ],
    ];
    
    return _attributes;
}