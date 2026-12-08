// Feather disable all

function __BactaBufferAlign(_buffer, _alignment)
{
    repeat ((_alignment - (buffer_tell(_buffer) mod _alignment)) mod _alignment)
    {
        buffer_write(_buffer, buffer_u8, 0);
    }
}