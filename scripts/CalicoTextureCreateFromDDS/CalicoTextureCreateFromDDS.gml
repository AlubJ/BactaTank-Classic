// Feather disable all

function CalicoTextureCreateFromDDS(_owner, _buffer, _name = "")
{
    var _handle = GXTextureCreateFromDDS(_buffer, 0, -1, true, _name);
    return CalicoResourceRegister(_owner, CALICO_RESOURCE_TEXTURE, _handle);
}