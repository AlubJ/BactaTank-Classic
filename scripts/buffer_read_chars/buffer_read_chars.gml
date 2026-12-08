/// @func buffer_read_chars(buffer, charCount)
/// @desc Read a string with a specific number of characters.
/// @param {Id.Buffer} buffer
/// @param {Real} charCount
function buffer_read_chars(_buffer, _charCount)
{
	var _string = "";
    
    repeat (_charCount)
    {
        _string += chr(buffer_read(_buffer, buffer_u8));
    }
    
    return _string;
}
