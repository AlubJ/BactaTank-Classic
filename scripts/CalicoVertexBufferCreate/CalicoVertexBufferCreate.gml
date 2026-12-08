// Feather disable all

function CalicoVertexBufferCreate(_owner, _buffer, _offset, _byteSize, _format = undefined, _name = "")
{
    static _system = __CalicoSystem();
    
    var _handle = GXVertexBufferCreate(_buffer, _offset, _byteSize, _format ?? _system.__previewFormat, 0, true, _name);
    return CalicoResourceRegister(_owner, CALICO_RESOURCE_VERTEX_BUFFER, _handle);
}