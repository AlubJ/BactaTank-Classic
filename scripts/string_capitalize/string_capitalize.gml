function string_capitalize(_string)
{
    return string_upper(string_char_at(_string, 1)) + string_delete(_string, 1, 1);
}