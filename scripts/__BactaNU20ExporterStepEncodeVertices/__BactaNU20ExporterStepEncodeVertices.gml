// Feather disable all

function __BactaNU20ExporterStepEncodeVertices()
{
    try
    {
        var _meshes = __model.__meshes;
        var _materials = __model.__materials;
        var _count = array_length(_meshes);
        var _start = get_timer();
        
        if (__cursor == 0)
        {
            __encode.meshBuffers = array_create(_count, undefined);
            __encode.meshMaterials = __BactaMeshEncodingMaterials(__model);
        }
        
        repeat (_count - __cursor)
        {
            var _mesh = _meshes[__cursor];
            var _materialIndex = __encode.meshMaterials[__cursor];
            
            if (_materialIndex >= 0)
            {
                var _material = _materials[_materialIndex];
                var _layout = _material.GetVertexLayout();
                var _buffer = __BactaVertexEncode(_mesh.vertices, _mesh.vertexCount, _layout);
                
                __encode.meshBuffers[__cursor] = _buffer;
                array_push(__encode.buffers, _buffer);
            }
            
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
        
        __cursor = 0;
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}