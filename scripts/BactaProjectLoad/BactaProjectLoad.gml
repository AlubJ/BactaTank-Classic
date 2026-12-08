// Feather disable all

function BactaProjectLoad(_projectFile)
{
    if (BactaProjectIsOpen())
    {
        __BactaError($"Project file already open, please close before loading a new one.");
    }
    
    if (!file_exists(_projectFile))
    {
        __BactaError($"Project file `{_projectFile}` does not exist.");
    }
    
    if (string_lower(filename_ext(_projectFile)) != ".bproj")
    {
        __BactaError($"Project file `{_projectFile}` is the wrong format.");
    }
    
    var _buffer = buffer_load(_projectFile);
    var _jsonString = buffer_read(_buffer, buffer_text);
    buffer_delete(_buffer);
    
    var _projectStruct = undefined;
    
    try
    {
        _projectStruct = json_parse(_jsonString);
    }
    catch (_e)
    {
        __BactaError($"Project file `{_projectFile}` could not be loaded. It may be corrupted.");
    }
    
    if (!is_struct(_projectStruct))
    {
        __BactaError($"Project file must be a struct at the root.");
    }
    
    if (!variable_struct_exists(_projectStruct, "version"))
    {
        __BactaError($"Project file does not have a version identifier.");
    }
    
    switch (_projectStruct[$ "version"])
    {
        case 1:
            __BactaProjectLoadV1(_projectStruct, _projectFile);
            break;
        default:
            __BactaError($"Project file of version `{_projectStruct[$ "version"]}` cannot be loaded. Version not compatible.");
            break;
    }
}