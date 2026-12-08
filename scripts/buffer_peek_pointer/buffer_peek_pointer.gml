/// @func buffer_peek_pointer(buffer, offset)
/// @desc Peek a relative pointer from a buffer and return the absolute offset.
/// @param {Id.Buffer} buffer
/// @param {Real} offset
/// @returns {Real}
function buffer_peek_pointer(_buffer, _offset)
{
	var _value = buffer_peek(_buffer, _offset, buffer_s32);
	return (_value == 0) ? 0 : _offset + _value;
}
