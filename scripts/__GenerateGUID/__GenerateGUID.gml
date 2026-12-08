// Feather disable all

function __GenerateGUID(_asUppercase = false)
{
	var _buffer = buffer_create(36, buffer_fixed, 1);
	
	static __WriteBytes = function(_buffer, _count, _upper)
    {
		repeat(_count)
        {
            buffer_write(_buffer, buffer_text, __StringToHex(irandom_range(0,255), 2, _upper));
        }
	}
	
	__WriteBytes(_buffer, 4, _asUppercase);
	buffer_write(_buffer, buffer_text, "-");
	__WriteBytes(_buffer, 2, _asUppercase);
	buffer_write(_buffer, buffer_text, "-");
	__WriteBytes(_buffer, 2, _asUppercase);
	buffer_write(_buffer, buffer_text, "-");
	__WriteBytes(_buffer, 2, _asUppercase);
	buffer_write(_buffer, buffer_text, "-");
	__WriteBytes(_buffer, 6, _asUppercase);
	buffer_seek(_buffer, buffer_seek_start, 14); // this character is always a "4" (guid version marker)
	buffer_write(_buffer, buffer_text, "4");
	buffer_seek(_buffer, buffer_seek_start, 19); // this character is always a "a,b,8,9" (definition of guidv4)
	buffer_write(_buffer, buffer_text, (_asUppercase ? choose("8","9","A","B") : choose("8","9","a","b")));
	
	buffer_seek(_buffer, buffer_seek_start, 0);
    
    var _return = buffer_read(_buffer, buffer_text);
    
    buffer_delete(_buffer);
    
	return _return;
}