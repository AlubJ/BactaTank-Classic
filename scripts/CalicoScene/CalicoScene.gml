// Feather disable all

function CalicoScene() constructor
{
    __revision = 0;
    
    static Reset = function()
    {
        __followCamera = true;
        __ambient = [0.2, 0.2, 0.22, 1];
        __colorFactor = [1, 1, 1, 1];
        __tint = [2, 2, 2, 2];
        __lights = [
            { enabled: true, yaw: -35, pitch: 35, color: [1, 1, 1, 1], intensity: 1, specular: 1 },
            { enabled: true, yaw: 50, pitch: 10, color: [0.45, 0.5, 0.6, 1], intensity: 0.6, specular: 0.3 },
            { enabled: true, yaw: 160, pitch: 30, color: [0.6, 0.6, 0.7, 1], intensity: 0.8, specular: 0.5 },
        ];
        __ignoreVertexColor = false;
        
        MarkChanged();
    }
    
    static MarkChanged = function()
    {
        __revision++;
    }
    
    static GetRevision = function()
    {
        return __revision;
    }
    
    static GetFollowCamera = function()
    {
        return __followCamera;
    }
    
    static SetFollowCamera = function(_follow)
    {
        __followCamera = _follow;
        MarkChanged();
    }
    
    static GetAmbient = function()
    {
        return __ambient;
    }
    
    static SetAmbient = function(_rgba)
    {
        __ambient = _rgba;
        MarkChanged();
    }
    
    static GetLightCount = function()
    {
        return array_length(__lights);
    }
    
    static GetLight = function(_index)
    {
        return __lights[_index];
    }
    
    static __GetUniforms = function(_view)
    {
        // ps2ShineMtx world normal to view space then to texture space
        var _shine = array_create(16, 0);
        
        var _r = 0;
        repeat (3)
        {
            _shine[_r * 4] = _view[_r * 4] * 0.5;
            _shine[_r * 4 + 1] = -_view[_r * 4 + 1] * 0.5;
            _r++;
        }
        
        _shine[12] = 0.5;
        _shine[13] = 0.5;
        _shine[15] = 1;
        
        var _uniforms = {
            sceneAmbient: __ambient,
            colorFactor: __colorFactor,
            shineMatrix: _shine,
            tint: __tint,
            ignoreVertexColor: __ignoreVertexColor,
        };
        
        var _i = 0;
        repeat (array_length(__lights))
        {
            var _light = __lights[_i];
            var _cosPitch = dcos(_light.pitch);
            var _x = _cosPitch * dsin(_light.yaw);
            var _y = dsin(_light.pitch);
            var _z = _cosPitch * dcos(_light.yaw);
            
            if (__followCamera)
            {
                _z = -_z;
            }
            else
            {
                var _vx = _x * _view[0] + _y * _view[4] + _z * _view[8];
                var _vy = _x * _view[1] + _y * _view[5] + _z * _view[9];
                var _vz = _x * _view[2] + _y * _view[6] + _z * _view[10];
                
                _x = _vx;
                _y = _vy;
                _z = _vz;
            }
            
            var _length = max(0.0001, point_distance_3d(0, 0, 0, _x, _y, _z));
            var _on = _light.enabled ? 1 : 0;
            
            _uniforms[$ $"lightDir{_i}"] = [_x / _length, _y / _length, _z / _length, _light.intensity * _on];
            _uniforms[$ $"lightColor{_i}"] = [_light.color[0] * _on, _light.color[1] * _on, _light.color[2] * _on, _light.specular * _on];
            
            _i++;
        }
        
        return _uniforms;
    }
    
    Reset();
}