// Feather disable all

function BactaAnimationSamplePose(_animation, _model, _frame)
{
    var _boneCount = _model.GetBoneCount();
    var _nodeCount = min(_boneCount, _animation.GetNodeCount());
    var _pose = array_create(_boneCount, undefined);
    var _scales = array_create(_boneCount * 3, 1);
    var _values = array_create(9, 0);
    
    // Playback frames to stored frames
    var _stored = 0;
    
    if (_animation.playbackFrameCount > 1)
    {
        _stored = clamp(_frame, 0, _animation.playbackFrameCount - 1) * (_animation.frameCount - 1) / (_animation.playbackFrameCount - 1);
    }
    
    var _f0 = floor(_stored);
    var _f1 = min(_f0 + 1, max(0, _animation.frameCount - 1));
    var _t = _stored - _f0;
    
    var _quaternion = _animation.UsesQuaternionBlend();
    var _identityRule = _animation.UsesIdentityRule();
    
    var _n = 0;
    repeat (_nodeCount)
    {
        var _bone = _model.GetBone(_n);
        var _bind = _bone.bindMatrix;
        var _flags = _animation.GetNodeFlags(_n);
        
        var _c = 0;
        repeat (9)
        {
            var _a = _animation.GetValue(_n, _c, _f0);
            _values[_c] = _a + (_animation.GetValue(_n, _c, _f1) - _a) * _t;
            _c++;
        }
        
        // Rotation as rows, in the animation's space
        var _rotation = undefined;
        
        if (_identityRule && (_flags & 0x20))
        {
            var _matrix = _bone.matrix;
            var _identity = [ _matrix[0], _matrix[1], _matrix[2], _matrix[4], _matrix[5], _matrix[6], _matrix[8], _matrix[9], _matrix[10] ];
            
            if (_flags & 0x01)
            {
                _rotation = __BactaMatrix3Multiply(__BactaEulerRows(_values[3], _values[4], _values[5]), _identity);
            }
            else
            {
                _rotation = _identity;
            }
        }
        else if (_flags & 0x01)
        {
            if (_quaternion)
            {
                var _q0 = __BactaEulerQuat(_animation.GetValue(_n, 3, _f0), _animation.GetValue(_n, 4, _f0), _animation.GetValue(_n, 5, _f0));
                var _q1 = __BactaEulerQuat(_animation.GetValue(_n, 3, _f1), _animation.GetValue(_n, 4, _f1), _animation.GetValue(_n, 5, _f1));
                
                _rotation = __BactaQuatRows(__BactaQuatSlerp(_q0, _q1, _t));
            }
            else
            {
                _rotation = __BactaEulerRows(_values[3], _values[4], _values[5]);
            }
        }
        else
        {
            // Bind rotation, flipped into the animation's space
            _rotation = [ _bind[0], _bind[1], -_bind[2], _bind[4], _bind[5], -_bind[6], -_bind[8], -_bind[9], _bind[10] ];
        }
        
        // Scale
        var _sx = 1;
        var _sy = 1;
        var _sz = 1;
        
        if ((_flags & 0x08) && !(_flags & 0x40))
        {
            _sx = _values[6];
            _sy = _values[7];
            _sz = _values[8];
        }
        
        _scales[_n * 3] = _sx;
        _scales[_n * 3 + 1] = _sy;
        _scales[_n * 3 + 2] = _sz;
        
        // Inverse parent scale on rotation and scale only, translation is left alone
        var _ix = 1;
        var _iy = 1;
        var _iz = 1;
        var _parent = _bone.parent;
        
        if ((_flags & 0x10) && _parent >= 0 && _parent < _n)
        {
            _ix = (_scales[_parent * 3] != 0) ? 1 / _scales[_parent * 3] : 1;
            _iy = (_scales[_parent * 3 + 1] != 0) ? 1 / _scales[_parent * 3 + 1] : 1;
            _iz = (_scales[_parent * 3 + 2] != 0) ? 1 / _scales[_parent * 3 + 2] : 1;
        }
        
        // Translation, in the animation's space
        var _tx = _bind[12];
        var _ty = _bind[13];
        var _tz = -_bind[14];
        
        if (_flags & 0x02)
        {
            _tx = _values[0];
            _ty = _values[1];
            _tz = _values[2];
        }
        
        // Flip Z back into model space
        _pose[_n] = [
             _rotation[0] * _sx * _ix,  _rotation[1] * _sx * _iy, -_rotation[2] * _sx * _iz, 0,
             _rotation[3] * _sy * _ix,  _rotation[4] * _sy * _iy, -_rotation[5] * _sy * _iz, 0,
            -_rotation[6] * _sz * _ix, -_rotation[7] * _sz * _iy,  _rotation[8] * _sz * _iz, 0,
             _tx, _ty, -_tz, 1,
        ];
        
        _n++;
    }
    
    return _pose;
}