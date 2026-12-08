/// @func buffer_jump(buffer, offset)
/// @desc Jump to an absolute position in a buffer.
/// @param {Id.Buffer} buffer
/// @param {Real} offset
function buffer_jump(_buffer, _offset)
{
	return buffer_seek(_buffer, buffer_seek_start, _offset);
}
