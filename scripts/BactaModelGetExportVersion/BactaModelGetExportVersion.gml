// Feather disable all

function BactaModelGetExportVersion()
{
    static _system = __BactaSystem();
    return _system.__modelExportVersion;
}