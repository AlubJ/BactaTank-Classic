// Feather disable all

function BactaModelDeserialize(_buffer)
{
    var _total = buffer_get_size(_buffer);
    
    if (_total < BACTA_MODEL_HEADER_SIZE)
    {
        __BactaFail("This file isn't a BactaTank model.");
    }
    
    buffer_seek(_buffer, buffer_seek_start, 0);
    
    if (buffer_read_chars(_buffer, 4) != BACTA_MODEL_MAGIC)
    {
        __BactaFail("This file isn't a BactaTank model.");
    }
    
    var _major = buffer_read(_buffer, buffer_u8);
    var _minor = buffer_read(_buffer, buffer_u8);
    var _flags = buffer_read(_buffer, buffer_u16);
    var _crc = buffer_read(_buffer, buffer_u32);
    var _dataCount = buffer_read(_buffer, buffer_u32);
    var _metaSize = buffer_read(_buffer, buffer_u32);
    var _metaStored = buffer_read(_buffer, buffer_u32);
    buffer_read(_buffer, buffer_u32);
    buffer_read(_buffer, buffer_u32);
    
    if (_major > BACTA_MODEL_VERSION_MAJOR)
    {
        __BactaFail($"Model version (v{_major}.{_minor}) is incompatible with this version of BactaTank.");
    }
    
    if (_minor > BACTA_MODEL_VERSION_MINOR)
    {
        __BactaAlert($"This model was saved by a newer BactaTank (v{_major}.{_minor}). Some data might be lost.");
    }
    
    if ((buffer_crc32(_buffer, BACTA_MODEL_HEADER_SIZE, _total - BACTA_MODEL_HEADER_SIZE) & 0xFFFFFFFF) != _crc)
    {
        __BactaFail("This model is damaged.");
    }
    
    // META
    var _metaBuffer = __BactaModelReadBlock(_buffer, _metaSize, _metaStored, "metadata");
    var _json = buffer_read(_metaBuffer, buffer_text);
    buffer_delete(_metaBuffer);
    
    var _meta = undefined;
    
    try
    {
        _meta = json_parse(_json);
    }
    catch (_e)
    {
        __BactaFail("Model metadata is damaged.");
    }
    
    __BactaBufferSkipAlign(_buffer, 16);
    
    // DATA
    var _data = [  ];
    var _model = undefined;
    
    try
    {
        repeat (_dataCount)
        {
            if (buffer_tell(_buffer) + 16 > _total || buffer_read_chars(_buffer, 4) != BACTA_MODEL_DATA_MAGIC)
            {
                __BactaFail($"Data block {array_length(_data)} is damaged.");
            }
            
            var _usage = buffer_read_chars(_buffer, 4);
            var _size = buffer_read(_buffer, buffer_u32);
            var _stored = buffer_read(_buffer, buffer_u32);
            
            array_push(_data, { usage: _usage, buffer: __BactaModelReadBlock(_buffer, _size, _stored, $"Data block {array_length(_data)}"), used: false });
            __BactaBufferSkipAlign(_buffer, 16);
        }
        
        _model = __BactaModelUnpackMeta(_meta, _data);
    }
    finally
    {
        var _i = 0;
        repeat (array_length(_data))
        {
            if (_model == undefined || !_data[_i].used)
            {
                buffer_delete(_data[_i].buffer);
            }
            
            _i++;
        }
    }
    
    buffer_seek(_buffer, buffer_seek_start, 0);
    
    return { model: _model, extra: is_struct(_meta[$ "extra"]) ? _meta.extra : {  } };
}