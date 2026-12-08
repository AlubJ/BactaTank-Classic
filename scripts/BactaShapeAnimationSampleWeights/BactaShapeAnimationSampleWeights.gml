// Feather disable all

function BactaShapeAnimationSampleWeights(_blend, _group, _frame)
{
    var _count = _blend.channelsPerGroup;
    var _weights = array_create(_count, 0);
    
    if (_group < 0 || _group >= _blend.GetGroupCount())
    {
        return _weights;
    }
    
    var _f0 = floor(_frame);
    var _t = _frame - _f0;
    
    var _c = 0;
    repeat (_count)
    {
        var _a = _blend.GetValue(_group, _c, _f0);
        _weights[_c] = _a + (_blend.GetValue(_group, _c, _f0 + 1) - _a) * _t;
        _c++;
    }
    
    return _weights;
}