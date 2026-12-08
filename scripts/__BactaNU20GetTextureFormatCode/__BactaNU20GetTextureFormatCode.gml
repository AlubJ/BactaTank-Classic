// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20GetTextureFormatCode(_fourCC)
{
    if (__file.version >= 3)
    {
        switch (_fourCC)
        {
            case "DXT1":
            {
                return 1;
            }
            case "DXT3":
            {
                return 4;
            }
            case "DXT5":
            {
                return 6;
            }
        }
    }
    else
    {
        switch (_fourCC)
        {
            case "DXT1":
            {
                return 12;
            }
            case "DXT3":
            {
                return 0;
            }
            case "DXT5":
            {
                return 15;
            }
        }
    }
    
    __BactaFail($"Texture format {_fourCC} isn't supported, only DXT1, DXT3 and DXT5.");
    return 0;
}
