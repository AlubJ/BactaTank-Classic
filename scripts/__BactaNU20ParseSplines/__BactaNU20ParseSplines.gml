// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseSplines()
{
    var _splines = __ParseStructArray("spline", __registry.root.splines, __registry.root.splineCount, 0x0C, _system.__nu20SplineFields);
    
    var _i = 0;
    repeat (array_length(_splines))
    {
        var _spline = _splines[_i];
        
        if (_spline.points != 0 && !__IsGarbage(_spline.points))
        {
            // The SST0 record header is before the points
            var _recordOffset = _spline.points - 8;
            
            __RegisterFields("splineRecord", _recordOffset, 8, _system.__nu20SplineRecordFields);
            __RegisterData("splinePoints", _spline.points, _spline.pointCount * _spline.pointSize);
        }
        
        _i++;
    }
}