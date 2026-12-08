function AppMeshLoad(_path)
{
    var _model = BactaModelGet();
    var _mesh = undefined;
    
    try
    {
        var _buffer = buffer_load(_path);
        
        if (_buffer == -1)
        {
            UIMessage("Couldn't load mesh", $"{filename_name(_path)} couldn't be read.");
            return undefined;
        }
        
        var _json = (buffer_get_size(_buffer) > 0 && buffer_read(_buffer, buffer_u8) == ord("{"));
        buffer_delete(_buffer);
        
        _mesh = _json ? BactaMeshLoad(_path) : BactaMeshLoadLegacy(_path, _model.GetBoneCount());
    }
    catch (_e)
    {
        BactaAlertsClear();
        UIMessage("Couldn't load mesh", _e[$ "message"] ?? string(_e));
        return undefined;
    }
    
    _mesh.path = _path;
    
    var _alerts = BactaAlertsCollect();
    
    var _i = 0;
    repeat (8)
    {
        var _bone = _mesh.bones[_i];
        
        if (_bone != 0xFF && _bone >= _model.GetBoneCount())
        {
            array_push(_alerts, $"Bone palette slot {_i} is set to bone {_bone}, which doesn't exist. Set the slot manually in the inspector.");
        }
        
        _i++;
    }
    
    AppAlertsShow("Mesh warnings", _alerts);
    
    return _mesh;
}