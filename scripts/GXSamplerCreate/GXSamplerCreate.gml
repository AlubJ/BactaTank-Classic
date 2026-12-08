// Feather disable all

function GXSamplerCreate(_description = {})
{
    if (!is_struct(_description))
    {
        __GXError("GXSamplerCreate: the description must be a struct (or left out)");
    }

    var _filter = _description[$ "filter"] ?? "linear";
    var _anisotropy = _description[$ "anisotropy"] ?? 1;

    if (_filter == "anisotropic")
    {
        _filter = "linear";

        if (_anisotropy <= 1)
        {
            _anisotropy = 16;
        }
    }

    var _min = _description[$ "min"] ?? _filter;
    var _mag = _description[$ "mag"] ?? _filter;
    var _mip = _description[$ "mip"] ?? _filter;

    var _address = _description[$ "address"] ?? "wrap";
    var _addressU = _description[$ "addressU"] ?? _address;
    var _addressV = _description[$ "addressV"] ?? _address;
    var _addressW = _description[$ "addressW"] ?? _address;

    var _comparison = _description[$ "comparison"] ?? "";

    var _border = _description[$ "borderColor"] ?? [0, 0, 0, 0];

    if (!is_array(_border) || array_length(_border) != 4)
    {
        __GXError("GXSamplerCreate: borderColor must be an array of four numbers [r, g, b, a]");
    }

    var _handle = __GXSamplerCreate(_min, _mag, _mip, _anisotropy, _addressU, _addressV, _addressW, _comparison,
        _border[0], _border[1], _border[2], _border[3],
        _description[$ "minLod"] ?? 0, _description[$ "maxLod"] ?? GX_LOD_UNLIMITED, _description[$ "lodBias"] ?? 0,
        _description[$ "name"] ?? "");

    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _handle;
}