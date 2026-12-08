// Feather disable all

function __BactaProjectCreateDefault()
{
    var _projectStruct = {  };
    
    with (_projectStruct)
    {
        name = "";
        file = "";
        game = 0;
        type = "";
        directory = "";
        
        version = BACTA_PROJECT_VERSION;
        
        models = [  ];
        
        loadedModel = undefined;
        
        cacheDirectory = StashDirectoryGetTemporary() + __GenerateGUID(true) + "/";
    }
    
    return _projectStruct;
}