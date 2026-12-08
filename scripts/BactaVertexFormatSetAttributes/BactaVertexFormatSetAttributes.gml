// Feather disable all

function BactaVertexFormatSetAttributes(_format, _hasTexture, _attributes)
{
    var _table = __BactaVertexFormatAttributes();
    var _current = BactaVertexFormatGetAttributes(_format, _hasTexture);
    
    var _i = 0;
    repeat (array_length(_table))
    {
        var _entry = _table[_i];
        var _want = ((_attributes & _entry[0]) != 0);
        var _has = ((_current & _entry[0]) != 0);
        
        if (_want && !_has)
        {
            _format |= _entry[1];
        }
        else if (!_want && _has)
        {
            _format &= ~_entry[2];
        }
        
        _i++;
    }
    
    var _count = 0;
    repeat (4)
    {
        if ((_attributes & (BACTA_VERTEX_UV0 << _count)) == 0)
        {
            break;
        }
        
        _count++;
    }
    
    if (_count != __BactaVertexFormatUVCount(_format, _hasTexture))
    {
        _format = (_format & ~0x3800) | (_count << 11);
    }
    
    return _format;
}