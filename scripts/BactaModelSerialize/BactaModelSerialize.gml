// Feather disable all

function BactaModelSerialize(_model, _extra = {  })
{
    var _data = [  ];
    var _meta = __BactaModelPackMeta(_model, _data);
    _meta.extra = _extra;
    
    var _json = json_stringify(_meta);
    var _metaSize = string_byte_length(_json);
    var _metaBuffer = buffer_create(max(1, _metaSize), buffer_fixed, 1);
    buffer_write(_metaBuffer, buffer_text, _json);
    
    var _metaPacked = buffer_compress(_metaBuffer, 0, _metaSize);
    var _metaPackedSize = buffer_get_size(_metaPacked);
    var _metaCompressed = (_metaPackedSize < _metaSize);
    
    var _buffer = buffer_create(BACTA_MODEL_HEADER_SIZE + _metaSize + 16, buffer_grow, 1);
    
    // Header
    buffer_write(_buffer, buffer_text, BACTA_MODEL_MAGIC);
    buffer_write(_buffer, buffer_u8, BACTA_MODEL_VERSION_MAJOR);
    buffer_write(_buffer, buffer_u8, BACTA_MODEL_VERSION_MINOR);
    buffer_write(_buffer, buffer_u16, 0);
    buffer_write(_buffer, buffer_u32, 0);
    buffer_write(_buffer, buffer_u32, array_length(_data));
    buffer_write(_buffer, buffer_u32, _metaSize);
    buffer_write(_buffer, buffer_u32, _metaCompressed ? _metaPackedSize : _metaSize);
    buffer_write(_buffer, buffer_u32, 0);
    buffer_write(_buffer, buffer_u32, 0);
    
    // META
    if (_metaCompressed)
    {
        __BactaBufferWriteBuffer(_buffer, _metaPacked, _metaPackedSize);
    }
    else
    {
        __BactaBufferWriteBuffer(_buffer, _metaBuffer, _metaSize);
    }
    
    buffer_delete(_metaBuffer);
    buffer_delete(_metaPacked);
    
    __BactaBufferAlign(_buffer, 16);
    
    // DATA
    var _i = 0;
    repeat (array_length(_data))
    {
        var _source = _data[_i].buffer;
        var _size = buffer_get_size(_source);
        var _packed = buffer_compress(_source, 0, _size);
        var _packedSize = buffer_get_size(_packed);
        var _compressed = (_packedSize < _size);
        
        buffer_write(_buffer, buffer_text, BACTA_MODEL_DATA_MAGIC);
        buffer_write(_buffer, buffer_text, _data[_i].usage);
        buffer_write(_buffer, buffer_u32, _size);
        buffer_write(_buffer, buffer_u32, _compressed ? _packedSize : _size);
        
        if (_compressed)
        {
            __BactaBufferWriteBuffer(_buffer, _packed, _packedSize);
        }
        else
        {
            __BactaBufferWriteBuffer(_buffer, _source, _size);
        }
        
        buffer_delete(_packed);
        __BactaBufferAlign(_buffer, 16);
        
        _i++;
    }
    
    var _total = buffer_tell(_buffer);
    buffer_resize(_buffer, _total);
    
    buffer_seek(_buffer, buffer_seek_start, 8);
    buffer_write(_buffer, buffer_u32, buffer_crc32(_buffer, BACTA_MODEL_HEADER_SIZE, _total - BACTA_MODEL_HEADER_SIZE) & 0xFFFFFFFF);
    buffer_seek(_buffer, buffer_seek_start, 0);
    
    return _buffer;
}