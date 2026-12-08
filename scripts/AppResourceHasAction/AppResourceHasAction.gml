// Feather disable all

function AppResourceHasAction(_type, _action)
{
    static _actions = {
        duplicate: [ "texture", "material", "mesh", "locator", "gameModel" ],
        remove: [ "texture", "material", "mesh", "locator", "gameModel", "layer" ],
        replace: [ "texture", "material", "mesh", "locator", "bone" ],
        reload: [ "texture", "material", "mesh", "locator" ],
        export: [ "texture", "material", "mesh", "locator", "bone" ],
    };
    
    var _types = _actions[$ _action];
    
    return (_types != undefined && array_contains(_types, _type));
}