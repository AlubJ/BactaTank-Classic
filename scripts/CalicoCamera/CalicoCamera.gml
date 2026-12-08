// Feather disable all

function CalicoCamera() constructor
{
    __target = [0, 0, 0];
    __yaw = -140;
    __pitch = 25;
    __distance = 5;
    __fov = 45;
    __aspect = 1;
    
    __orbitSpeed = 0.4;
    __zoomSpeed = 0.1;
    __minDistance = 0.01;
    __maxDistance = 1000;
    __sceneRadius = 1;
    
    __changed = true;
    
    __mode = CALICO_CAMERA_ORBIT;
    __lookSpeed = 0.2;
    __flySpeed = 1;
    
    static GetPosition = function()
    {
        var _cosPitch = dcos(__pitch);
        
        return [
            __target[0] + __distance * _cosPitch * dsin(__yaw),
            __target[1] + __distance * dsin(__pitch),
            __target[2] + __distance * _cosPitch * dcos(__yaw),
        ];
    }
    
    static GetForward = function()
    {
        var _eye = GetPosition();
        var _x = __target[0] - _eye[0];
        var _y = __target[1] - _eye[1];
        var _z = __target[2] - _eye[2];
        var _length = max(0.0001, point_distance_3d(0, 0, 0, _x, _y, _z));
        
        return [_x / _length, _y / _length, _z / _length];
    }
    
    static GetView = function()
    {
        var _eye = GetPosition();
        return matrix_build_lookat(_eye[0], _eye[1], _eye[2], __target[0], __target[1], __target[2], 0, 1, 0);
    }
    
    static GetProjection = function()
    {
        var _near = max(0.0001, __distance * 0.001);
        var _far = max(__distance * 100, __sceneRadius * 4);
        
        return matrix_build_projection_perspective_fov(__fov, __aspect, _near, _far);
    }
    
    static GetViewProjection = function()
    {
        return matrix_multiply(GetView(), GetProjection());
    }
    
    static SetAspect = function(_aspect)
    {
        if (_aspect != __aspect)
        {
            __aspect = _aspect;
            __changed = true;
        }
    }
    
    static Orbit = function(_dx, _dy)
    {
        if (_dx == 0 && _dy == 0)
        {
            return;
        }
        
        __yaw -= _dx * __orbitSpeed;
        __pitch = clamp(__pitch + _dy * __orbitSpeed, -89, 89);
        __changed = true;
    }
    
    static Pan = function(_dx, _dy, _viewportHeight)
    {
        if (_dx == 0 && _dy == 0)
        {
            return;
        }
        
        var _view = GetView();
        var _unitsPerPixel = 2 * __distance * dtan(__fov * 0.5) / max(1, _viewportHeight);
        
        var _i = 0;
        repeat (3)
        {
            __target[_i] += (_view[_i * 4 + 1] * _dy - _view[_i * 4] * _dx) * _unitsPerPixel;
            _i++;
        }
        
        __changed = true;
    }
    
    static Zoom = function(_wheel)
    {
        if (_wheel == 0)
        {
            return;
        }
        
        __distance = clamp(__distance * power(1 - __zoomSpeed, _wheel), __minDistance, __maxDistance);
        __changed = true;
    }
    
    #region Mode
    
    static GetMode = function()
    {
        return __mode;
    }
    
    static SetMode = function(_mode)
    {
        __mode = _mode;
        __changed = true;
    }
    
    #endregion
    
    #region Manual Controls
    
    static GetTarget = function()
    {
        return __target;
    }
    
    static SetTarget = function(_target)
    {
        __target = [_target[0], _target[1], _target[2]];
        __changed = true;
    }
    
    static SetPosition = function(_eye)
    {
        var _cosPitch = dcos(__pitch);
        
        __target[0] = _eye[0] - __distance * _cosPitch * dsin(__yaw);
        __target[1] = _eye[1] - __distance * dsin(__pitch);
        __target[2] = _eye[2] - __distance * _cosPitch * dcos(__yaw);
        __changed = true;
    }
    
    static GetYaw = function()
    {
        return __yaw;
    }
    
    static GetPitch = function()
    {
        return __pitch;
    }
    
    static SetAngles = function(_yaw, _pitch)
    {
        var _eye = GetPosition();
        
        __yaw = _yaw;
        __pitch = clamp(_pitch, -89, 89);
        
        if (__mode == CALICO_CAMERA_FLY)
        {
            SetPosition(_eye);
        }
        
        __changed = true;
    }
    
    static GetDistance = function()
    {
        return __distance;
    }
    
    static SetDistance = function(_distance)
    {
        __distance = clamp(_distance, __minDistance, __maxDistance);
        __changed = true;
    }
    
    static GetFov = function()
    {
        return __fov;
    }
    
    static SetFov = function(_fov)
    {
        __fov = clamp(_fov, 1, 170);
        __changed = true;
    }
    
    static GetFlySpeed = function()
    {
        return __flySpeed;
    }
    
    static SetFlySpeed = function(_speed)
    {
        __flySpeed = max(0.0001, _speed);
    }
    
    #endregion
    
    #region Fly
    
    static Look = function(_dx, _dy)
    {
        if (_dx == 0 && _dy == 0)
        {
            return;
        }
        
        SetAngles(__yaw + _dx * __lookSpeed, __pitch + _dy * __lookSpeed);
    }
    
    static Move = function(_forward, _right, _up)
    {
        var _f = GetForward();
        var _length = max(0.0001, sqrt(_f[0] * _f[0] + _f[2] * _f[2]));
        var _r = [_f[2] / _length, 0, -_f[0] / _length];
        
        var _i = 0;
        repeat (3)
        {
            __target[_i] += _f[_i] * _forward + _r[_i] * _right;
            _i++;
        }
        
        __target[1] += _up;
        __changed = true;
    }
    
    #endregion
    
    static Frame = function(_min, _max)
    {
        __target = [(_min[0] + _max[0]) * 0.5, (_min[1] + _max[1]) * 0.5, (_min[2] + _max[2]) * 0.5];
        
        var _radius = max(0.001, point_distance_3d(_min[0], _min[1], _min[2], _max[0], _max[1], _max[2]) * 0.5);
        __sceneRadius = _radius;
        __distance = clamp(_radius / dsin(__fov * 0.5), __minDistance, __maxDistance);
        __flySpeed = _radius;
        __changed = true;
    }
    
    static Reset = function(_min, _max)
    {
        __yaw = -140;
        __pitch = 25;
        __fov = 45;
        Frame(_min, _max);
    }
    
    static Navigate = function(_input)
    {
        if (__mode == CALICO_CAMERA_FLY)
        {
            __NavigateFly(_input);
            return;
        }
        
        if (_input.active)
        {
            var _panning = (_input.button == ImGuiMouseButton.Middle) || (_input.button == ImGuiMouseButton.Right) || keyboard_check(vk_shift);
            
            if (_panning)
            {
                Pan(_input.dx, _input.dy, _input.height);
            }
            else
            {
                Orbit(-_input.dx, _input.dy);
            }
        }
        
        Zoom(_input.wheel);
    }
    
    static __NavigateFly = function(_input)
    {
        if (_input.wheel != 0)
        {
            __flySpeed = clamp(__flySpeed * power(1.2, _input.wheel), 0.0001, 100000);
        }
        
        if (!_input.active)
        {
            return;
        }
        
        Look(_input.dx, _input.dy);
        
        var _forward = keyboard_check(ord("W")) - keyboard_check(ord("S"));
        var _right = keyboard_check(ord("D")) - keyboard_check(ord("A"));
        var _up = keyboard_check(ord("E")) - keyboard_check(ord("Q"));
        
        if (_forward == 0 && _right == 0 && _up == 0)
        {
            return;
        }
        
        var _step = __flySpeed * (delta_time / 1000000);
        
        if (keyboard_check(vk_shift))
        {
            _step *= 4;
        }
        
        Move(_forward * _step, _right * _step, _up * _step);
    }
}