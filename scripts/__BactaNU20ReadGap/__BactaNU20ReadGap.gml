// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadGap(_offset, _from, _to, _out)
{
    var _runStart = _from;
    var _position = _from;
    
    repeat (_to - _from)
    {
        if (_position >= _to)
        {
            break;
        }
        
        var _isPointer = ((_position & 3) == 0) && (_position + 4 <= _to) && (__Ptr(_offset + _position) != undefined);
        
        if (_isPointer)
        {
            if (_position > _runStart)
            {
                _out[$ "unk_" + BactaToHex(_runStart, 3)] = __ReadBytes(_offset + _runStart, _position - _runStart);
            }
            
            _out[$ "ptr_" + BactaToHex(_position, 3)] = __Ptr(_offset + _position);
            _position += 4;
            _runStart = _position;
        }
        else
        {
            _position++;
        }
    }
    
    if (_to > _runStart)
    {
        _out[$ "unk_" + BactaToHex(_runStart, 3)] = __ReadBytes(_offset + _runStart, _to - _runStart);
    }
}
