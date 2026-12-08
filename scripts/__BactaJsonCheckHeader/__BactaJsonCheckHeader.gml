// Feather disable all

function __BactaJsonCheckHeader(_data, _magic, _latest, _what)
{
    if (!is_struct(_data) || (_data[$ "magic"] ?? "") != _magic)
    {
        __BactaFail($"This file isn't a BactaTank {_what}.");
    }
    
    var _version = _data[$ "version"] ?? 0;
    
    if (!is_numeric(_version) || _version < 1 || _version > _latest)
    {
        __BactaFail($"This {_what} is version {_version}, which this version of BactaTank doesn't support.");
    }
    
    return _version;
}