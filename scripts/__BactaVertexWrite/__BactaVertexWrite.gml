// Feather disable all

function __BactaVertexWrite(_buffer, _codec, _value)
{
    switch (_codec)
    {
        case "f32":
        {
            buffer_write(_buffer, buffer_f32, _value);
            break;
        }
        case "f16":
        {
            buffer_write(_buffer, buffer_f16, _value);
            break;
        }
        case "snorm8":
        {
            buffer_write(_buffer, buffer_u8, clamp(round((_value + 1) * 0.5 * 255), 0, 255));
            break;
        }
        case "unorm8":
        {
            buffer_write(_buffer, buffer_u8, clamp(round(_value * 255), 0, 255));
            break;
        }
        case "u8":
        {
            buffer_write(_buffer, buffer_u8, clamp(round(_value), 0, 255));
            break;
        }
    }
}