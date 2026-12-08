// Feather disable all

function __BactaShapeAnimationHermite(_position, _start, _end, _inverseDuration, _valueStart, _valueEnd, _rateStart, _rateEnd)
{
    var _u = clamp((_position - _start) * _inverseDuration, 0, 1);
    var _duration = _end - _start;
    var _u2 = _u * _u;
    var _u3 = _u2 * _u;
    
    return (2 * _u3 - 3 * _u2 + 1) * _valueStart
         + (-2 * _u3 + 3 * _u2) * _valueEnd
         + (_u3 - 2 * _u2 + _u) * _duration * _rateStart
         + (_u3 - _u2) * _duration * _rateEnd;
}