// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20IsGarbage(_target)
{
    return (_target != 0) && (_target < 0 || _target >= __file.nu20Size);
}
