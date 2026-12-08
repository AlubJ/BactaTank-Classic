// Feather disable all

function CalicoIndexBufferCreateFromArray(_owner, _indices, _name = "")
{
    var _handle = GXIndexBufferCreateFromArray(_indices, GX_INDEX_BUFFER_16, true, _name);
    return CalicoResourceRegister(_owner, CALICO_RESOURCE_INDEX_BUFFER, _handle);
}