// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20RegisterData(_type, _offset, _size)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset) || _size <= 0)
    {
        return;
    }
    
    __Register(_type, _offset, _size, undefined);
}
