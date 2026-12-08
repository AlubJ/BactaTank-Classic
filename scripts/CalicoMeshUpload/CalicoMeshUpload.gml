// Feather disable all

function CalicoMeshUpload(_mesh)
{
    CalicoRelease(_mesh);
    _mesh.__gpuDirty = false;
    
    if (_mesh.vertexCount <= 0 || array_length(_mesh.indices) < 3)
    {
        return;
    }
    
    var _buffer = __CalicoPreviewVertexBuffer(_mesh);
    var _vertexBuffer = CalicoVertexBufferCreate(_mesh, _buffer, 0, buffer_get_size(_buffer));
    buffer_delete(_buffer);
    
    var _indexBuffer = CalicoIndexBufferCreateFromArray(_mesh, _mesh.indices);
    
    if (_vertexBuffer == -1 || _indexBuffer == -1)
    {
        CalicoRelease(_mesh);
        return;
    }
    
    _mesh.__gpu.vertexBuffer = _vertexBuffer;
    _mesh.__gpu.indexBuffer = _indexBuffer;
    _mesh.__gpuRevision = (_mesh[$ "__gpuRevision"] ?? 0) + 1;
    
    __CalicoShapeMerge(_mesh);
}