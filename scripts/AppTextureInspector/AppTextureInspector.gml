function AppTextureInspector() : AppInspector("Texture") constructor
{
    __view = undefined;
    __shown = undefined;
    __revision = -1;
    __cubeView = CALICO_CUBE_VIEW_CROSS;
    __zoom = 1;
    __pan = [ 0, 0 ];
    __channels = [ true, true, true, true ];
    __viewportReturn = {  };
    
    static __Get = function (_model, _index)
    {
        return _model.GetTexture(_index);
    }
    
    static __Render = function (_model, _texture)
    {
        __RenderPreview(_texture);
        ImGuiSpacing();
        __RenderDetails(_texture);
    }
    
    static __RenderPreview = function (_texture)
    {
        __Create();
        
        var _width = ImGuiGetContentRegionAvailX();
        var _height = _width;
        
        //if (_texture.cubemap)
        //{
        //    if (ImGuiRadioButton("Cross", __cubeView == CALICO_CUBE_VIEW_CROSS))
        //    {
        //        __cubeView = CALICO_CUBE_VIEW_CROSS;
        //        __shown = undefined;
        //    }
            
        //    ImGuiSameLine();
            
        //    if (ImGuiRadioButton("Panorama", __cubeView == CALICO_CUBE_VIEW_PANORAMA))
        //    {
        //        __cubeView = CALICO_CUBE_VIEW_PANORAMA;
        //        __shown = undefined;
        //    }
            
        //    _height = (__cubeView == CALICO_CUBE_VIEW_PANORAMA) ? _width * 0.5 : _width * 0.75;
        //}
        
        if (ImGuiBeginChild("TexturePreview", 0, _height, ImGuiChildFlags.Border))
        {
            if (_texture != __shown)
            {
                __zoom = 1;
                __pan = [ 0, 0 ];
            }
            
            if (_texture != __shown || BactaModelGetRevision() != __revision)
            {
                __shown = _texture;
                __revision = BactaModelGetRevision();
                __PushPreview();
            }
            
            UIViewport(__view.GetSurface(), 0, 0, __viewportReturn);
            
            if (__Navigate(__viewportReturn))
            {
                __PushPreview();
            }
            
            __view.Resize(__viewportReturn.width, __viewportReturn.height);
            __view.Render();
        }
        
        ImGuiEndChild();
    }
    
    static __RenderDetails = function (_texture)
    {
        var _handle = CalicoTextureGetHandle(_texture);
        
        if (ImGuiBeginChild("TextureDetails", 0, -1, ImGuiChildFlags.Border))
        {
            UIFormBegin(120);
            
            var _name = UIRowText("Name", _texture.name);
            
            if (UIChanged())
            {
                __edit.Apply("texture.set", [ __index ], { name: _name }, __SetValues);
            }
            
            UIRowValue("Size", $"{_texture.width} x {_texture.height}");
            UIRowValue("Format", (_texture.__gpu != undefined) ? string_upper(GXTextureGetFormat(_handle)) : "Unknown");
            UIRowValue("Mip levels", _texture.mipCount);
            UIRowValue("Cubemap", _texture.cubemap ? "True" : "False");
            UIRowValue("Data size", (_texture.data != undefined) ? $"0x{BactaToHex(buffer_get_size(_texture.data))} bytes" : "None");
            UIFormEnd();
        }
        
        ImGuiEndChild();
    }
    
    static __PushPreview = function ()
    {
        __view.FlushItems();
        __view.PushItem({
            interface: CALICO_INTERFACE_TEXTURE,
            texture: __shown,
            channels: variable_clone(__channels),
            cubeView: __cubeView,
            zoom: __zoom,
            pan: variable_clone(__pan),
        });
    }
    
    static __Navigate = function (_input)
    {
        var _changed = false;
        
        if (_input.hovered && ImGuiIsMouseDoubleClicked(ImGuiMouseButton.Left))
        {
            __zoom = 1;
            __pan = [ 0, 0 ];
            return true;
        }
        
        if (_input.active && (_input.dx != 0 || _input.dy != 0))
        {
            __pan[0] += _input.dx;
            __pan[1] += _input.dy;
            _changed = true;
        }
        
        if (_input.wheel != 0)
        {
            var _zoom = clamp(__zoom * power(1.25, _input.wheel), 0.1, 64);
            var _ratio = _zoom / __zoom;
            
            var _fromCentreX = _input.x - (_input.width * 0.5 + __pan[0]);
            var _fromCentreY = _input.y - (_input.height * 0.5 + __pan[1]);
            
            __pan[0] += _fromCentreX * (1 - _ratio);
            __pan[1] += _fromCentreY * (1 - _ratio);
            __zoom = _zoom;
            _changed = true;
        }
        
        return _changed;
    }
    
    static __Create = function ()
    {
        if (__view != undefined)
        {
            return;
        }
        
        __view = new CalicoView();
        __view.SetClearColor(c_black, 0);
    }
    
    static Destroy = function ()
    {
        if (__view != undefined)
        {
            __view.Destroy();
            __view = undefined;
        }
    }
    
    static __SetValues = function (_model, _args, _values)
    {
        return _model.SetTextureValues(_args[0], _values);
    }
}