// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20TagToU32(_tag)
{
    return ord(string_char_at(_tag, 1))
        | (ord(string_char_at(_tag, 2)) << 8)
        | (ord(string_char_at(_tag, 3)) << 16)
        | (ord(string_char_at(_tag, 4)) << 24);
}
