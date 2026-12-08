function AppSceneWindow() : UIWindow("window.scene", "Scene") constructor
{
    static __cameraModes = [ "Orbit", "Fly" ];
    
    static render = function (_width, _height)
    {
        var _viewport = UIWindowGet("context.model", "window.viewport");
        
        if (!BactaModelIsOpen() || _viewport == undefined || _viewport.GetRenderer() == undefined)
        {
            ImGuiText("There is no model currently open.");
            return;
        }
        
        UIHeader("Scene")
        
        if (ImGuiTreeNodeEx("Camera", ImGuiTreeNodeFlags.DefaultOpen))
        {
            __RenderCamera(_viewport);
            ImGuiTreePop();
        }
        
        if (ImGuiTreeNodeEx("Lighting", ImGuiTreeNodeFlags.DefaultOpen))
        {
            __RenderLighting(_viewport);
            ImGuiTreePop();
        }
        
        if (ImGuiTreeNodeEx("Blend Shapes", ImGuiTreeNodeFlags.DefaultOpen))
        {
            __RenderShapes();
            ImGuiTreePop();
        }
    }
    
    static __RenderCamera = function (_viewport)
    {
        var _camera = _viewport.GetCamera();
        
        UIFormBegin(90);
        
        var _mode = UIRowCombo("Mode", _camera.GetMode(), __cameraModes);
        
        if (UIWidgetEdited())
        {
            _camera.SetMode(_mode);
        }
        
        UIFormEnd();
        
        var _fly = (_camera.GetMode() == CALICO_CAMERA_FLY);
        
        UIGroupBegin(_fly ? "Position" : "Target");
        UIFormBegin(90);
        
        var _point = _fly ? _camera.GetPosition() : _camera.GetTarget();
        var _x = UIRowFloat("X", _point[0], 0.01);
        var _edited = UIWidgetEdited();
        var _y = UIRowFloat("Y", _point[1], 0.01);
        _edited |= UIWidgetEdited();
        var _z = UIRowFloat("Z", _point[2], 0.01);
        _edited |= UIWidgetEdited();
        
        if (_edited)
        {
            if (_fly)
            {
                _camera.SetPosition([ _x, _y, _z ]);
            }
            else
            {
                _camera.SetTarget([ _x, _y, _z ]);
            }
        }
        
        UIFormEnd();
        UIGroupEnd();
        
        UIGroupBegin("View");
        UIFormBegin(90);
        
        var _yaw = UIRowSlider("Yaw", ((_camera.GetYaw() + 180) mod 360 + 360) mod 360 - 180, -180, 180, "%.1f");
        _edited = UIWidgetEdited();
        var _pitch = UIRowSlider("Pitch", _camera.GetPitch(), -89, 89, "%.1f");
        _edited |= UIWidgetEdited();
        
        if (_edited)
        {
            _camera.SetAngles(_yaw, _pitch);
        }
        
        if (!_fly)
        {
            var _distance = UIRowFloat("Distance", _camera.GetDistance(), 0.01, 0.01, 1000);
            
            if (UIWidgetEdited())
            {
                _camera.SetDistance(_distance);
            }
        }
        
        var _fov = UIRowSlider("FOV", _camera.GetFov(), 10, 120, "%.0f");
        
        if (UIWidgetEdited())
        {
            _camera.SetFov(_fov);
        }
        
        if (_fly)
        {
            var _speed = UIRowFloat("Fly Speed", _camera.GetFlySpeed(), 0.01, 0.0001, 100000);
            
            if (UIWidgetEdited())
            {
                _camera.SetFlySpeed(_speed);
            }
        }
        
        UIFormEnd();
        
        if (_fly)
        {
            ImGuiTextDisabled("Hold a mouse button on the view:\nDrag to look, WASD to move, Q/E down and up,\nShift to go faster and wheel to change speed.");
        }
        
        ImGuiSpacing();
        
        if (ImGuiButton("Reset Camera", ImGuiGetContentRegionAvailX()))
        {
            CmdrCommandRun("viewport.camera.reset", [ _viewport ]);
        }
        
        ImGuiSpacing();
        UIGroupEnd();
    }
    
    static __RenderLighting = function (_viewport)
    {
        var _scene = _viewport.GetRenderer().GetScene();
        
        UIFormBegin(140);
        
        var _follow = UIRowCheckbox("Follow Camera", _scene.GetFollowCamera());
        
        if (UIWidgetEdited())
        {
            _scene.SetFollowCamera(_follow);
        }
        
        var _ambient = UIRowColor("Ambient", _scene.GetAmbient(), undefined, ImGuiColorEditFlags.NoAlpha);
        
        if (UIWidgetEdited())
        {
            _scene.SetAmbient(_ambient);
        }
        
        UIFormEnd();
        
        var _i = 0;
        repeat (_scene.GetLightCount())
        {
            var _light = _scene.GetLight(_i);
            
            ImGuiPushID(_i);
            UIGroupBegin($"Light {_i + 1}");
            UIFormBegin(140);
            
            var _enabled = UIRowCheckbox("Enabled", _light.enabled);
            
            if (UIWidgetEdited())
            {
                _light.enabled = _enabled;
                _scene.MarkChanged();
            }
            
            var _color = UIRowColor("Color", _light.color, undefined, ImGuiColorEditFlags.NoAlpha);
            
            if (UIWidgetEdited())
            {
                _light.color = _color;
                _scene.MarkChanged();
            }
            
            var _intensity = UIRowFloat("Intensity", _light.intensity, 0.01, 0, 4);
            
            if (UIWidgetEdited())
            {
                _light.intensity = _intensity;
                _scene.MarkChanged();
            }
            
            var _specular = UIRowFloat("Specular", _light.specular, 0.01, 0, 4);
            
            if (UIWidgetEdited())
            {
                _light.specular = _specular;
                _scene.MarkChanged();
            }
            
            var _yaw = UIRowSlider("Yaw", _light.yaw, -180, 180, "%.0f");
            
            if (UIWidgetEdited())
            {
                _light.yaw = _yaw;
                _scene.MarkChanged();
            }
            
            var _pitch = UIRowSlider("Pitch", _light.pitch, -89, 89, "%.0f");
            
            if (UIWidgetEdited())
            {
                _light.pitch = _pitch;
                _scene.MarkChanged();
            }
            
            UIFormEnd();
            ImGuiPopID();
            UIGroupEnd();
            
            _i++;
        }
        
        ImGuiSpacing();
        
        if (ImGuiButton("Reset Lighting", ImGuiGetContentRegionAvailX()))
        {
            CmdrCommandRun("viewport.scene.reset", [ _viewport ]);
        }
        
        ImGuiSpacing();
    }
    
    static __RenderShapes = function ()
    {
        var _model = BactaModelGet();
        var _count = _model.GetShapeChannelCount();
        
        if (_count == 0)
        {
            ImGuiTextDisabled("This model has no blend shapes.");
            ImGuiSpacing();
            return;
        }
        
        var _active = AppPreviewGetActive();
        var _animated = (_active != undefined && _active.blend != undefined && AppPreviewIsPlaying());
        var _weights = CalicoShapeWeightsGet(_count);
        var _changed = false;
        
        if (_animated)
        {
            ImGuiBeginDisabled(true);
            ImGuiTextWrapped($"Animated by {__AppPreviewName(_active.blend.name)}. Pause the animation or choose no blend animation in the timeline to edit.");
            ImGuiEndDisabled();
            UIReadOnlyBegin();
        }
        
        UIFormBegin(90);
        
        var _i = 0;
        repeat (_count)
        {
            var _value = UIRowFloat($"Shape {_i}", _weights[_i], 0.01, 0, 0, "%.3f", 0);
            
            if (UIWidgetEdited())
            {
                _weights[_i] = _value;
                _changed = true;
            }
            
            _i++;
        }
        
        UIFormEnd();
        
        if (_animated)
        {
            UIReadOnlyEnd();
        }
        
        ImGuiBeginDisabled(_animated);
        
        ImGuiSpacing();
        
        if (ImGuiButton("Reset Shapes", ImGuiGetContentRegionAvailX()))
        {
            _weights = array_create(_count, 0);
            _changed = true;
        }
        
        ImGuiEndDisabled();
        
        if (_changed && !_animated)
        {
            CalicoShapeWeightsSet(_model, _weights);
        }
        
        ImGuiSpacing();
    }
}