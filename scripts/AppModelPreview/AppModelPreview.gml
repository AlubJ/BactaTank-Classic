function AppModelPreview() constructor
{
    __camera = undefined;
    __renderer = undefined;
    __view = undefined;
    __viewportReturn = {  };
    
    __key = undefined;
    __model = undefined;
    __revision = -1;
    __gridColor = undefined;
    
    static Render = function (_key, _builder)
    {
        __Create();
        
        var _model = BactaModelGet();
        var _revision = BactaModelGetRevision();
        var _gridColor = ReggieGet("viewport", "gridColor");
        
        if (_key != __key || _model != __model || _revision != __revision || !array_equals(_gridColor, __gridColor ?? [  ]))
        {
            __gridColor = variable_clone(_gridColor);
            var _reframe = (_key != __key || _model != __model);
            
            __key = _key;
            __model = _model;
            __revision = _revision;
            
            __renderer.FlushStatic();
            __renderer.PushStaticItem({ vertexBuffer: CalicoPrimitiveGet(CALICO_PRIMITIVE_GRID), color: __gridColor });
            
            var _bounds = _builder(__renderer, _model);
            var _min = _bounds.boundsMin;
            var _max = _bounds.boundsMax;
            
            if (_reframe)
            {
                __camera.Reset(_min, _max);
            }
            else
            {
                __camera.SetTarget([ (_min[0] + _max[0]) * 0.5, (_min[1] + _max[1]) * 0.5, (_min[2] + _max[2]) * 0.5 ]);
            }
        }
        
        var _height = ImGuiGetContentRegionAvailX();
        
        if (ImGuiBeginChild("Preview", 0, _height, ImGuiChildFlags.Border))
        {
            UIViewport(__view.GetSurface(), 0, 0, __viewportReturn);
            
            if (__viewportReturn.active)
            {
                __camera.Orbit(-__viewportReturn.dx, __viewportReturn.dy);
            }
            
            __camera.Zoom(__viewportReturn.wheel);
            
            __view.Resize(__viewportReturn.width, __viewportReturn.height);
            __view.Render();
        }
        
        ImGuiEndChild();
    }
    
    static Destroy = function ()
    {
        if (__view != undefined)
        {
            __view.Destroy();
            __view = undefined;
        }
    }
    
    static __Create = function ()
    {
        if (__view != undefined)
        {
            return;
        }
        
        __camera = new CalicoCamera();
        __renderer = new CalicoRenderer(__camera);
        __renderer.SetPoseEnabled(false);
        __renderer.SetShapesEnabled(true);
        __view = new CalicoView();
        __view.SetRenderer(__renderer);
        __view.SetClearColor(c_black, 0);
    }
}