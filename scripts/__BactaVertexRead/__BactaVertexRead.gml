// Feather disable all

function __BactaVertexRead(_buffer, _codec)
{
    switch (_codec)
    {
        case "f32":
        {
            return buffer_read(_buffer, buffer_f32);
        }
        case "f16":
        {
            return buffer_read(_buffer, buffer_f16);
        }
        case "snorm8":
        {
            return buffer_read(_buffer, buffer_u8) / 255 * 2 - 1;
        }
        case "unorm8":
        {
            return buffer_read(_buffer, buffer_u8) / 255;
        }
        case "u8":
        {
            return buffer_read(_buffer, buffer_u8);
        }
    }
    
    return 0;
}