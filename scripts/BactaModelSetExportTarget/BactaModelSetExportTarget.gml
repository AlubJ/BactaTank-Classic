// Feather disable all

function BactaModelSetExportTarget(_path, _version)
{
    static _system = __BactaSystem();
    
    _system.__modelExportPath = _path;
    _system.__modelExportVersion = _version;
}