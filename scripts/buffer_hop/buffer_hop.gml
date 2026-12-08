/// @func buffer_hop(buffer, offset)
/// @desc Jump to a relative position in a buffer.
/// @param {Id.Buffer} buffer
/// @param {Real} offset
function buffer_hop(_buffer, _offset)
{
	return buffer_seek(_buffer, buffer_seek_relative, _offset);
}
