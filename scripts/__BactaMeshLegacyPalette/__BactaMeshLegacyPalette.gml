// Feather disable all

function __BactaMeshLegacyPalette(_buffer, _boneCount)
{
    var _palette = array_create(8, 0);
    
    var _i = 0;
    repeat (8)
    {
        var _bone = buffer_read(_buffer, buffer_s8);
        
        if (_bone < 0)
        {
            _bone = 0xFF;
        }
        else if (_bone >= _boneCount)
        {
            _bone = 0;
        }
        
        _palette[_i] = _bone;
        _i++;
    }
    
    return _palette;
}