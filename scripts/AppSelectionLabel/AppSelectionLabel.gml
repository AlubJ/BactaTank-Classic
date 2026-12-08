// Feather disable all

function AppSelectionLabel()
{
    static _names = {
        texture: [ "Texture", "Textures" ],
        material: [ "Material", "Materials" ],
        mesh: [ "Mesh", "Meshes" ],
        bone: [ "Armature", "Armature" ],
        locator: [ "Locator", "Locators" ],
        gameModel: [ "Game Model", "Game Models" ],
        layer: [ "Layer", "Layers" ],
    };
    
    var _name = _names[$ AppSelectionGetType()];
    
    if (_name == undefined)
    {
        return "";
    }
    
    var _count = AppSelectionCount();
    
    return (_count > 1) ? $"{_count} {_name[1]}" : _name[0];
}