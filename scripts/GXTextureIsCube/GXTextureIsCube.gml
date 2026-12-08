// Feather disable all

function GXTextureIsCube(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 5);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return (_value == 1);
}