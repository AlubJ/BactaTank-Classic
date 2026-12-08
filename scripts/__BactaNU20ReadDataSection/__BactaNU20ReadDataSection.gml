// Feather disable all

/// @self BactaNU20
function __BactaNU20ReadDataSection()
{
    var _start = __file.dataOffset + 4;
    var _position = __ReadDataTextures(_start);
    
    var _vertexBuffers = [  ];
    var _indexBuffers = [  ];
    
    _position = __ReadDataBuffers(_position, _vertexBuffers);
    _position = __ReadDataBuffers(_position, _indexBuffers);
    
    __ReadMeshBuffers(_vertexBuffers, _indexBuffers);
    
    LaunchLog($"[Import] Data: {array_length(__data.textures)} texture slots, {array_length(_vertexBuffers)} vertex buffers, {array_length(_indexBuffers)} index buffers, {array_length(__data.meshes)} meshes");
    LaunchLog($"[Import] Data: read {_position - _start} of {__file.dataSize} bytes");
}