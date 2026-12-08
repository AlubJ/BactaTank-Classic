// Feather disable all

function BactaArmatureLoad(_path)
{
    return BactaArmatureDeserialize(__BactaJsonLoad(_path, "armature"));
}