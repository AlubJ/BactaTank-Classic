// Feather disable all

function __BactaNU20ImporterStepDecodeVertices()
{
    try
    {
        var _meshes = __model.__meshes;
        var _materials = __model.__materials;
        var _count = array_length(_meshes);
        var _start = get_timer();
        
        if (__cursor == 0)
        {
            __vertexMismatches = 0;
        }
        
        repeat (_count - __cursor)
        {
            var _mesh = _meshes[__cursor];
            var _source = __data.meshes[__cursor];
            var _material = _materials[__data.meshMaterials[__cursor]];
            var _layout = BactaVertexFormatGetLayout(_material.vertexFormat, _material.textureIndex != -1);
            
            _mesh.vertices = __BactaVertexDecode(_source.vertexBuffer, _mesh.vertexCount, _layout);
            
            if (BACTA_RUNNING_FROM_IDE)
            {
                var _encoded = __BactaVertexEncode(_mesh.vertices, _mesh.vertexCount, _layout);
                var _size = buffer_get_size(_source.vertexBuffer);
                
                if (buffer_get_size(_encoded) != _size || buffer_crc32(_encoded, 0, _size) != buffer_crc32(_source.vertexBuffer, 0, _size))
                {
                    __vertexMismatches++;
                    LaunchLog($"[Import] Mesh {__cursor} doesn't re-encode 1:1 (format 0x{BactaToHex(_material.vertexFormat)})");
                }
                
                buffer_delete(_encoded);
            }
            
            buffer_delete(_source.vertexBuffer);
            _source.vertexBuffer = undefined;
            
            __cursor++;
            
            if ((get_timer() - _start) > CMDR_TASK_BUDGET_MS * 1000)
            {
                break;
            }
        }
        
        if (__cursor < _count)
        {
            return __cursor / _count;
        }
        
        __data.meshes = [  ];
        __cursor = 0;
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}