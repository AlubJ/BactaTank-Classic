// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadSpecialName()
{
    var _specials = __GetObjects("displaySpecial");
    
    return (array_length(_specials) > 0) ? __ReadString(_specials[0].name) : "character";
}
