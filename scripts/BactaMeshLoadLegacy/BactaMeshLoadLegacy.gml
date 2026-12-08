// Feather disable all

///
/// legacy support from old bacta. might be the worst format i've designed, why didn't i just make it a json?
///
function BactaMeshLoadLegacy(_path, _boneCount)
{
    var _buffer = buffer_load(_path);
    
    if (_buffer == -1)
    {
        __BactaFail($"Couldn't read {filename_name(_path)}.");
    }
    
    var _mesh = undefined;
    
    try
    {
        if (buffer_read(_buffer, buffer_string) != "BactaTankMesh")
        {
            __BactaFail("This isn't a BactaTank mesh file.");
        }
        
        buffer_read(_buffer, buffer_string); // PCGHG
        var _version = buffer_read(_buffer, buffer_f32);
        
        if (abs(_version - 0.5) < 0.001 || abs(_version - 0.4) < 0.001)
        {
            _mesh = __BactaMeshLegacyReadV05(_buffer, _boneCount);
        }
        else
        {
            _mesh = __BactaMeshLegacyReadV03(_buffer, _boneCount);
        }
    }
    catch (_e)
    {
        buffer_delete(_buffer);
        throw _e;
    }
    
    buffer_delete(_buffer);
    
    _mesh.name = filename_change_ext(filename_name(_path), "");
    __BactaMeshLegacyCheck(_mesh);
    
    return _mesh;
}