// Feather disable all

function BactaBone() constructor
{
    static _system = __BactaSystem();
    
    __BactaFieldsInit(self, _system.__nu20BoneFields);
    
    name = "";
    bindMatrix = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
    inverseBindMatrix = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
}