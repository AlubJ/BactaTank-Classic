// Feather disable all

function __BactaVertexFormatUVCount(_format, _hasTexture)
{
    var _mode = (_format >> 11) & 7;
    
    if (_mode == 0)
    {
        return _hasTexture ? 1 : 0;
    }
    
    if (_mode == 5)
    {
        return 2;
    }
    
    return (_mode <= 4) ? _mode : 0;
}