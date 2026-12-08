// Feather disable all

function __BactaTextureGetFourCC(_texture)
{
    if (_texture.__fourCC == undefined)
    {
        _texture.__fourCC = (_texture.data != undefined && buffer_exists(_texture.data)) ? __BactaTextureDDSInfo(_texture.data).fourCC : "";
    }
    
    return _texture.__fourCC;
}