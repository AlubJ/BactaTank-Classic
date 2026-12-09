// Feather disable all

function BactaTexture() constructor
{
    name = "";
    importOptions = undefined;
    data = undefined;
    width = 0;
    height = 0;
    mipCount = 0;
    cubemap = false;
    checksum = array_create(16, 0);
    flags = 0;
    unknown = {  };
    path = "";
    
    __fourCC = undefined;
    __gpu = undefined;
    __gpuDirty = true;
    
    static GenerateChecksum = function()
    {
        var _md5 = buffer_md5(data, 0, buffer_get_size(data));
        
        var _i = 0;
        repeat (16)
        {
            checksum[_i] = ord(string_char_at(_md5, _i + 1));
            _i++;
        }
    }
    
    static Clone = function()
    {
        var _clone = new BactaTexture();
        
        if (data != undefined && buffer_exists(data))
        {
            var _size = buffer_get_size(data);
            _clone.data = buffer_create(_size, buffer_fixed, 1);
            buffer_copy(data, 0, _size, _clone.data, 0);
        }
        
        _clone.name = name;
        _clone.width = width;
        _clone.height = height;
        _clone.mipCount = mipCount;
        _clone.cubemap = cubemap;
        _clone.flags = flags;
        _clone.unknown = variable_clone(unknown);
        
        return _clone;
    }
    
    static Destroy = function()
    {
        if (data != undefined && buffer_exists(data))
        {
            buffer_delete(data);
        }
        
        data = undefined;
        
        if (__gpu != undefined)
        {
            __gpu.Release();
        }
    }
}