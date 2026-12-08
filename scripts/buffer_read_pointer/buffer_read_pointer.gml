/// @func buffer_read_pointer(buffer)
/// @desc Read a relative pointer from a buffer and return the absolute offset.
/// @param {Id.Buffer} buffer
/// @returns {Real}
function buffer_read_pointer(_buffer)
{
	var _offset = buffer_tell(_buffer);
	var _value  = buffer_read(_buffer, buffer_s32);
	return (_value == 0) ? 0 : _offset + _value;
}
