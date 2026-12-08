// Feather disable all

function __BactaTextureDDSValidate(_fourCC)
{
    switch (_fourCC)
    {
        case "DXT1":
        case "DXT3":
        case "DXT5":
            return true;
        default:
            return false;
    }
}