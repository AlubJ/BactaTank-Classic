// Feather disable all

function __BactaNU20Destroy()
{
    // File
    if (__file.nu20Buffer != undefined && buffer_exists(__file.nu20Buffer))
    {
        buffer_delete(__file.nu20Buffer);
    }
    
    __file.nu20Buffer = undefined;
    
    // Data section
    var _i = 0;
    repeat (array_length(__data.textures))
    {
        var _data = __data.textures[_i].data;
        
        if (_data != undefined && buffer_exists(_data))
        {
            buffer_delete(_data);
        }
        
        _i++;
    }
    
    _i = 0;
    repeat (array_length(__data.meshes))
    {
        var _mesh = __data.meshes[_i];
        
        if (_mesh.vertexBuffer != undefined && buffer_exists(_mesh.vertexBuffer))
        {
            buffer_delete(_mesh.vertexBuffer);
        }
        
        _i++;
    }
    
    __data.textures = [  ];
    __data.textureSlotMap = [  ];
    __data.meshes = [  ];
    
    // Encoded buffers
    _i = 0;
    repeat (array_length(__encode.buffers))
    {
        var _buffer = __encode.buffers[_i];
        
        if (buffer_exists(_buffer))
        {
            buffer_delete(_buffer);
        }
        
        _i++;
    }
    
    __encode.vertexBuffers = [  ];
    __encode.indices = [  ];
    __encode.buffers = [  ];
    __encode.meshBuffers = [  ];
    
    // Writing
    if (__write.data != undefined && buffer_exists(__write.data))
    {
        buffer_delete(__write.data);
    }
    
    if (__write.nu20 != undefined && buffer_exists(__write.nu20))
    {
        buffer_delete(__write.nu20);
    }
    
    if (__write.buffer != undefined && buffer_exists(__write.buffer))
    {
        buffer_delete(__write.buffer);
    }
    
    __write.data = undefined;
    __write.nu20 = undefined;
    __write.buffer = undefined;
    __write.pointers = [  ];
}
