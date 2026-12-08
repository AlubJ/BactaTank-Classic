// Feather disable all

function BactaVertexFormatGetAttributes(_format, _hasTexture)
{
    var _table = __BactaVertexFormatAttributes();
    var _attributes = BACTA_VERTEX_POSITION;
    
    var _i = 0;
    repeat (array_length(_table))
    {
        var _entry = _table[_i];
        
        if ((_format & _entry[2]) != 0)
        {
            _attributes |= _entry[0];
        }
        
        _i++;
    }
    
    _i = 0;
    repeat (__BactaVertexFormatUVCount(_format, _hasTexture))
    {
        _attributes |= (BACTA_VERTEX_UV0 << _i);
        _i++;
    }
    
    return _attributes;
}