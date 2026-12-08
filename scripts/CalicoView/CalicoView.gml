// Feather disable all

function CalicoView(_width = 1, _height = 1) constructor
{
    __renderer = undefined;
    __surface = -1;
    __width = max(1, floor(_width));
    __height = max(1, floor(_height));
    __scale = 1;
    __clearColor = make_color_rgb(31, 31, 31);
    __clearAlpha = 1;
    __changed = true;
    __items = [  ];
    
    static SetRenderer = function(_renderer)
    {
        __renderer = _renderer;
        __changed = true;
    }
    
    static Resize = function(_width, _height)
    {
        _width = max(1, floor(_width));
        _height = max(1, floor(_height));
        
        if (_width != __width || _height != __height)
        {
            __width = _width;
            __height = _height;
            __changed = true;
        }
    }
    
    static SetScale = function(_scale)
    {
        _scale = clamp(_scale, 0.1, 1);
        
        if (_scale != __scale)
        {
            __scale = _scale;
            __changed = true;
        }
    }
    
    static SetClearColor = function(_color, _alpha = 1)
    {
        __clearColor = _color;
        __clearAlpha = clamp(_alpha, 0, 1);
        __changed = true;
    }
    
    static Render = function(_force = false)
    {
        static _system = __CalicoSystem();
        
        var _surfaceWidth = max(1, floor(__width * __scale));
        var _surfaceHeight = max(1, floor(__height * __scale));
        var _lost = !surface_exists(__surface);
        
        if (!_force && !_lost && !__changed && !__ItemsChanged() && (__renderer == undefined || !__renderer.__IsChanged()))
        {
            return false;
        }
        
        if (_lost)
        {
            __surface = surface_create(_surfaceWidth, _surfaceHeight);
        }
        else if (surface_get_width(__surface) != _surfaceWidth || surface_get_height(__surface) != _surfaceHeight)
        {
            surface_resize(__surface, _surfaceWidth, _surfaceHeight);
        }
        
        surface_set_target(__surface);
        
        var _zWrite = gpu_get_zwriteenable();
        gpu_set_zwriteenable(true);
        draw_clear_alpha(__clearColor, __clearAlpha);
        gpu_set_zwriteenable(_zWrite);
        
        GXBegin();
        
        if (__renderer != undefined)
        {
            var _camera = __renderer.__camera;
            _camera.SetAspect(_surfaceWidth / _surfaceHeight);
            __renderer.__Draw(_camera.GetViewProjection(), _surfaceWidth, _surfaceHeight);
            _camera.__changed = false;
        }
        
        var _i = 0;
        repeat (array_length(__items))
        {
            var _item = __items[_i];
            var _interface = _system.__interfaces[$ _item.interface];
            
            if (_interface != undefined)
            {
                _interface.DrawItem2D(_item, _surfaceWidth, _surfaceHeight);
            }
            
            _i++;
        }
        
        GXEnd();
        
        surface_reset_target();
        
        __changed = false;
        return true;
    }
    
    static GetSurface = function()
    {
        return __surface;
    }
    
    static GetWidth = function()
    {
        return __width;
    }
    
    static GetHeight = function()
    {
        return __height;
    }
    
    static Destroy = function()
    {
        if (surface_exists(__surface))
        {
            surface_free(__surface);
        }
        
        __surface = -1;
    }
    
    static PushItem = function(_item)
    {
        array_push(__items, _item);
        __changed = true;
    }
    
    static FlushItems = function()
    {
        __items = [  ];
        __changed = true;
    }
    
    static __ItemsChanged = function()
    {
        var _i = 0;
        repeat (array_length(__items))
        {
            var _texture = __items[_i][$ "texture"];
            
            if (_texture != undefined && _texture.__gpuDirty)
            {
                return true;
            }
            
            _i++;
        }
        
        return false;
    }
}