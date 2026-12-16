// Feather disable all

function BactaVertexFormatGetLayout(_descriptor, _hasTexture)
{
    var _elements = [  ];
    var _offset = 0;
    
    _offset = __BactaVertexElementAdd(_elements, _offset, "f32", [["position", 3]], "POSITION", 0);
    
    var _vectors = [
        ["normal",   0x880008,  0x4,  "NORMAL",   0],
        ["tangent",  0x1000020, 0x10, "TANGENT",  0],
        ["binormal", 0x2000080, 0x40, "TEXCOORD", 4],
    ];
    
    var _i = 0;
    repeat (array_length(_vectors))
    {
        var _vector = _vectors[_i];
        
        if ((_descriptor & _vector[1]) != 0)
        {
            _offset = __BactaVertexElementAdd(_elements, _offset, "snorm8", [[_vector[0], 4]], _vector[3], _vector[4]);
        }
        else if ((_descriptor & _vector[2]) != 0)
        {
            _offset = __BactaVertexElementAdd(_elements, _offset, "f32", [[_vector[0], 3]], _vector[3], _vector[4]);
        }
        
        _i++;
    }
    
    static _bgra = [ 2, 1, 0, 3 ];
    
    if ((_descriptor & 0x100) != 0)
    {
        _offset = __BactaVertexElementAdd(_elements, _offset, "unorm8", [["color0", 4]], "COLOR", 0, _bgra);
    }
    
    if ((_descriptor & 0x600) != 0)
    {
        _offset = __BactaVertexElementAdd(_elements, _offset, "unorm8", [["color1", 4]], "COLOR", 1, _bgra);
    }
    
    var _mode = (_descriptor >> 11) & 7;
    var _codec = ((_descriptor & 0x8000000) != 0) ? "f16" : "f32";
    
    if (_mode == 0 && _hasTexture)
    {
        _mode = 1;
    }
    
    switch (_mode)
    {
        case 1:
        {
            _offset = __BactaVertexElementAdd(_elements, _offset, _codec, [["uv0", 2]], "TEXCOORD", 0);
            break;
        }
        case 2:
        {
            _offset = __BactaVertexElementAdd(_elements, _offset, _codec, [["uv0", 2], ["uv1", 2]], "TEXCOORD", 0);
            break;
        }
        case 3:
        {
            _offset = __BactaVertexElementAdd(_elements, _offset, _codec, [["uv0", 2], ["uv1", 2]], "TEXCOORD", 0);
            _offset = __BactaVertexElementAdd(_elements, _offset, _codec, [["uv2", 2]], "TEXCOORD", 1);
            break;
        }
        case 4:
        {
            _offset = __BactaVertexElementAdd(_elements, _offset, _codec, [["uv0", 2], ["uv1", 2]], "TEXCOORD", 0);
            _offset = __BactaVertexElementAdd(_elements, _offset, _codec, [["uv2", 2], ["uv3", 2]], "TEXCOORD", 1);
            break;
        }
        case 5:
        {
            if (_codec == "f16")
            {
                __BactaFail($"Vertex descriptor 0x{BactaToHex(_descriptor)} uses an unsupported half-float UV mode 5.");
            }
            else
            {
                _offset = __BactaVertexElementAdd(_elements, _offset, "f32", [["uv0", 2]], "TEXCOORD", 0);
                _offset = __BactaVertexElementAdd(_elements, _offset, "f32", [["uv1", 2]], "TEXCOORD", 1);
            }
            break;
        }
    }
    
    if ((_descriptor & 0x8000) != 0)
    {
        _offset = __BactaVertexElementAdd(_elements, _offset, "unorm8", [["blendWeights", 4]], "BLENDWEIGHT", 0);
    }
    else if ((_descriptor & 0x4000) != 0)
    {
        _offset = __BactaVertexElementAdd(_elements, _offset, "f32", [["blendWeights", 2]], "BLENDWEIGHT", 0);
    }
    
    if ((_descriptor & 0x20000) != 0)
    {
        _offset = __BactaVertexElementAdd(_elements, _offset, "u8", [["blendIndices", 4]], "BLENDINDICES", 0);
    }
    else if ((_descriptor & 0x10000) != 0)
    {
        _offset = __BactaVertexElementAdd(_elements, _offset, "f32", [["blendIndices", 3]], "BLENDINDICES", 0);
    }
    
    if ((_descriptor & 0x4000000) != 0)
    {
        _offset = __BactaVertexElementAdd(_elements, _offset, "unorm8", [["extra0", 4]], "TEXCOORD", 6);
        _offset = __BactaVertexElementAdd(_elements, _offset, "unorm8", [["extra1", 4]], "TEXCOORD", 7);
    }
    
    return {
        elements: _elements,
        stride: _offset,
        morphs: ((_descriptor & 0x400000) != 0)
    };
}