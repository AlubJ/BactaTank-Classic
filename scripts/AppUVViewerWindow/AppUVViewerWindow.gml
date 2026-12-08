function AppUVViewerWindow() : UIWindow("window.uvViewer", "UV Viewer") constructor
{
    __shortcutScope = "window.uvViewer";
    __viewportReturn = {  };
    __view = undefined;
    __surface = -1;
    __buffer = undefined;
    __meshes = [  ];
    __texture = undefined;
    __uvSet = 0;
    __showTexture = true;
    __zoom = 1;
    __pan = [ 0, 0 ];
    __selection = undefined;
    __revision = -1;
    __builtUVSet = -1;
    __dirty = true;
    __showGrid = true;
    __toolbarWidth = 0;
    
    static deinit = function ()
    {
        if (__view != undefined)
        {
            __view.Destroy();
            __view = undefined;
        }
        
        if (surface_exists(__surface))
        {
            surface_free(__surface);
        }
        
        __surface = -1;
        __FreeBuffer();
    }
    
    static render = function (_width, _height)
    {
        var _model = BactaModelGet();
        
        if (_model == undefined)
        {
            ImGuiText("There is no model currently open.");
            return;
        }
        
        __Refresh(_model);
        __RenderToolbar();
        
        if (ImGuiBeginChild("UVs", 0, 0, ImGuiChildFlags.Border))
        {
            UIViewport(__GetSurfaces(), 0, 0, __viewportReturn);
            
            if (__Navigate(__viewportReturn))
            {
                __dirty = true;
            }
            
            __Draw(__viewportReturn.width, __viewportReturn.height);
        }
        
        ImGuiEndChild();
    }
    
    static Export = function ()
    {
        if (__buffer == undefined)
        {
            UIMessage("Nothing to export", "Select a texture, material, mesh, game model or layer that has UVs first.");
            return;
        }
        
        var _width = 1024;
        var _height = 1024;
        
        if (__texture != undefined)
        {
            _width = max(1, __texture.width);
            _height = max(1, __texture.height);
        }
        
        var _path = StashDialogSave("Export UVs", [ "png" ], "uvs.png");
        
        if (_path == "")
        {
            return;
        }
        
        var _surface = surface_create(_width, _height);
        
        surface_set_target(_surface);
        draw_clear_alpha(c_black, 0);
        matrix_set(matrix_world, matrix_build(0, 0, 0, 0, 0, 0, _width, _height, 1));
        vertex_submit(__buffer, pr_linelist, -1);
        matrix_set(matrix_world, matrix_build_identity());
        surface_reset_target();
        
        surface_save(_surface, _path);
        surface_free(_surface);
    }
    
    static __RenderToolbar = function ()
    {
        UIAlignRight(__toolbarWidth);
        var _startX = ImGuiGetCursorPosX();
        
        if (UIIconButton("uvViewer.uvSet", "icon.uv", $"UV Set (UV{__uvSet})"))
        {
            ImGuiOpenPopup("UVViewerSet");
        }
        
        ImGuiSameLine(0, 4);
        
        ImGuiBeginDisabled(__texture == undefined);
        var _texture = UIIconToggle("uvViewer.texture", "icon.image", "Toggle Texture", __showTexture);
        ImGuiEndDisabled();
        
        if (_texture != __showTexture)
        {
            __showTexture = _texture;
            __dirty = true;
        }
        
        ImGuiSameLine(0, 4);
        
        var _grid = UIIconToggle("uvViewer.grid", "icon.grid.toggle", "Toggle Grid", __showGrid);
        
        if (_grid != __showGrid)
        {
            __showGrid = _grid;
            __dirty = true;
        }
        
        ImGuiSameLine(0, 4);
        
        ImGuiBeginDisabled(__buffer == undefined);
        
        if (UIIconButton("uvViewer.export", "icon.save", "Export UVs as PNG" + AppBindTooltip("uvViewer.export", "window.uvViewer")))
        {
            CmdrCommandRun("uvViewer.export", [ self ]);
        }
        
        ImGuiEndDisabled();
        ImGuiSameLine(0, 0);
        
        __toolbarWidth = ImGuiGetCursorPosX() - _startX;
        ImGuiNewLine();
        
        __RenderSetPopup();
    }
    
    static __RenderSetPopup = function ()
    {
        static _uvSetNames = [ "UV0", "UV1", "UV2", "UV3" ];
        
        if (!ImGuiBeginPopup("UVViewerSet"))
        {
            return;
        }
        
        var _count = array_length(__meshes);
        
        ImGuiTextDisabled((_count == 1) ? "UV Set (1 mesh)" : $"UV Set ({_count} meshes)");
        ImGuiSeparator();
        
        var _s = 0;
        repeat (array_length(_uvSetNames))
        {
            if (ImGuiSelectable(_uvSetNames[_s], __uvSet == _s))
            {
                __uvSet = _s;
            }
            
            _s++;
        }
        
        ImGuiEndPopup();
    }
    
    static __Refresh = function (_model)
    {
        var _selection = AppSelectionGet();
        
        if (_selection == __selection && BactaModelGetRevision() == __revision && __uvSet == __builtUVSet)
        {
            return;
        }
        
        if (_selection != __selection)
        {
            __zoom = 1;
            __pan = [ 0, 0 ];
        }
        
        __selection = _selection;
        __revision = BactaModelGetRevision();
        __builtUVSet = __uvSet;
        
        var _type = AppSelectionGetType();
        var _index = AppSelectionGetIndex();
        
        __meshes = __ResolveMeshes(_model, _type, _index);
        __texture = __ResolveTexture(_model, _type, _index);
        __BuildBuffer(_model);
        __dirty = true;
    }
    
    static __ResolveMeshes = function (_model, _type, _index)
    {
        var _meshes = [  ];
        
        switch (_type)
        {
            case "texture":
                var _users = _model.GetTextureUsers(_index);
                
                var _u = 0;
                repeat (array_length(_users))
                {
                    var _user = _users[_u];
                    __AddMaterialMeshes(_model, is_array(_user) ? _user[0] : _user.material, _meshes);
                    _u++;
                }
                
                break;
            
            case "material":
                __AddMaterialMeshes(_model, _index, _meshes);
                break;
            
            case "mesh":
                if (_model.GetMesh(_index) != undefined)
                {
                    array_push(_meshes, _index);
                }
                
                break;
            
            case "gameModel":
                __AddUnique(_meshes, _model.GetGameModelMeshes(_index));
                break;
            
            case "layer":
                var _layer = _model.GetLayer(_index);
                
                if (_layer != undefined)
                {
                    var _p = 0;
                    repeat (array_length(_layer.placements))
                    {
                        __AddUnique(_meshes, _model.GetGameModelMeshes(_layer.placements[_p].model));
                        _p++;
                    }
                }
                
                break;
        }
        
        return _meshes;
    }
    
    static __AddMaterialMeshes = function (_model, _material, _meshes)
    {
        var _users = _model.GetMaterialUsers(_material);
        
        var _u = 0;
        repeat (array_length(_users))
        {
            var _gameModel = _model.GetGameModel(_users[_u].gameModel);
            
            if (_gameModel != undefined)
            {
                var _mesh = _gameModel.entries[_users[_u].entry].mesh;
                
                if (_model.GetMesh(_mesh) != undefined && !array_contains(_meshes, _mesh))
                {
                    array_push(_meshes, _mesh);
                }
            }
            
            _u++;
        }
    }
    
    static __AddUnique = function (_meshes, _add)
    {
        var _i = 0;
        repeat (array_length(_add))
        {
            if (!array_contains(_meshes, _add[_i]))
            {
                array_push(_meshes, _add[_i]);
            }
            
            _i++;
        }
    }
    
    static __ResolveTexture = function (_model, _type, _index)
    {
        var _texture = undefined;
        
        if (_type == "texture")
        {
            _texture = _model.GetTexture(_index);
        }
        else if (_type == "material")
        {
            var _material = _model.GetMaterial(_index);
            
            if (_material != undefined && _material.texture >= 0)
            {
                _texture = _model.GetTexture(_material.texture);
            }
        }
        
        if (_texture != undefined && _texture.cubemap)
        {
            _texture = undefined;
        }
        
        return _texture;
    }
    
    static __BuildBuffer = function (_model)
    {
        static _format = undefined;
        
        if (_format == undefined)
        {
            vertex_format_begin();
            vertex_format_add_position();
            vertex_format_add_color();
            _format = vertex_format_end();
        }
        
        __FreeBuffer();
        
        var _key = $"uv{__uvSet}";
        var _buffer = vertex_create_buffer();
        var _count = 0;
        
        vertex_begin(_buffer, _format);
        
        var _m = 0;
        repeat (array_length(__meshes))
        {
            var _mesh = _model.GetMesh(__meshes[_m]);
            var _uvs = _mesh.vertices[$ _key];
            
            if (is_array(_uvs) && array_length(_uvs) > 0)
            {
                var _color = __MeshColor(__meshes[_m]);
                var _offset = __GetTileOffset(_uvs);
                var _indices = _mesh.indices;
                var _strip = (_mesh.primitiveType == 6);
                var _a = 0;
                var _b = 0;
                var _c = 0;
                
                var _t = 0;
                repeat (_mesh.GetTriangleCount())
                {
                    if (_strip)
                    {
                        _a = _indices[_t];
                        _b = _indices[_t + 1];
                        _c = _indices[_t + 2];
                    }
                    else
                    {
                        _a = _indices[_t * 3];
                        _b = _indices[_t * 3 + 1];
                        _c = _indices[_t * 3 + 2];
                    }
                    
                    if (_a != _b && _b != _c && _a != _c)
                    {
                        __AddEdge(_buffer, _uvs, _a, _b, _offset, _color);
                        __AddEdge(_buffer, _uvs, _b, _c, _offset, _color);
                        __AddEdge(_buffer, _uvs, _c, _a, _offset, _color);
                        _count += 6;
                    }
                    
                    _t++;
                }
            }
            
            _m++;
        }
        
        vertex_end(_buffer);
        
        if (_count == 0)
        {
            vertex_delete_buffer(_buffer);
            return;
        }
        
        vertex_freeze(_buffer);
        __buffer = _buffer;
    }
    
    static __AddEdge = function (_buffer, _uvs, _a, _b, _offset, _color)
    {
        vertex_position(_buffer, _uvs[_a * 2] + _offset[0], _uvs[_a * 2 + 1] + _offset[1]);
        vertex_color(_buffer, _color, 1);
        vertex_position(_buffer, _uvs[_b * 2] + _offset[0], _uvs[_b * 2 + 1] + _offset[1]);
        vertex_color(_buffer, _color, 1);
    }
    
    static __GetTileOffset = function (_uvs)
    {
        var _counts = {  };
        var _bestCount = 0;
        var _bestU = 0;
        var _bestV = 0;
        
        var _i = 0;
        repeat (array_length(_uvs) div 2)
        {
            var _u = floor(_uvs[_i]);
            var _v = floor(_uvs[_i + 1]);
            var _key = $"{_u},{_v}";
            var _count = (_counts[$ _key] ?? 0) + 1;
            
            _counts[$ _key] = _count;
            
            if (_count > _bestCount)
            {
                _bestCount = _count;
                _bestU = _u;
                _bestV = _v;
            }
            
            _i += 2;
        }
        
        return [ -_bestU, -_bestV ];
    }
    
    static __FreeBuffer = function ()
    {
        if (__buffer != undefined)
        {
            vertex_delete_buffer(__buffer);
            __buffer = undefined;
        }
    }
    
    static __MeshColor = function (_index)
    {
        var _hue = frac(_index * 0.61803398875 + 0.1);
        
        return make_color_hsv(_hue * 255, 170, 255);
    }
    
    static __IsTextureShown = function ()
    {
        return (__showTexture && __texture != undefined);
    }
    
    static __GetRect = function (_width, _height)
    {
        var _textureWidth = 1;
        var _textureHeight = 1;
        
        if (__IsTextureShown())
        {
            _textureWidth = max(1, __texture.width);
            _textureHeight = max(1, __texture.height);
        }
        
        var _scale = min(_width / _textureWidth, _height / _textureHeight) * __zoom;
        var _drawWidth = _textureWidth * _scale;
        var _drawHeight = _textureHeight * _scale;
        
        return [ (_width - _drawWidth) * 0.5 + __pan[0], (_height - _drawHeight) * 0.5 + __pan[1], _drawWidth, _drawHeight ];
    }
    
    static __GetSurfaces = function ()
    {
        if (__IsTextureShown() && __view != undefined)
        {
            return [ __view.GetSurface(), __surface ];
        }
        
        return __surface;
    }
    
    static __Draw = function (_width, _height)
    {
        _width = max(1, floor(_width));
        _height = max(1, floor(_height));
        
        if (__IsTextureShown())
        {
            if (__view == undefined)
            {
                __view = new CalicoView();
                __view.SetClearColor(c_black, 0);
            }
            
            __view.Resize(_width, _height);
            
            if (__dirty)
            {
                __view.FlushItems();
                __view.PushItem({
                    interface: CALICO_INTERFACE_TEXTURE,
                    texture: __texture,
                    zoom: __zoom,
                    pan: variable_clone(__pan),
                });
            }
            
            __view.Render();
        }
        
        var _lost = !surface_exists(__surface);
        
        if (_lost)
        {
            __surface = surface_create(_width, _height);
        }
        else if (surface_get_width(__surface) != _width || surface_get_height(__surface) != _height)
        {
            surface_resize(__surface, _width, _height);
            _lost = true;
        }
        
        if (!__dirty && !_lost)
        {
            return;
        }
        
        var _rect = __GetRect(_width, _height);
        
        surface_set_target(__surface);
        draw_clear_alpha(c_black, 0);
        
        if (__showGrid)
        {
            __DrawGrid(_rect);
        }
        
        if (__buffer != undefined)
        {
            matrix_set(matrix_world, matrix_build(_rect[0], _rect[1], 0, 0, 0, 0, _rect[2], _rect[3], 1));
            vertex_submit(__buffer, pr_linelist, -1);
            matrix_set(matrix_world, matrix_build_identity());
        }
        
        surface_reset_target();
        
        __dirty = false;
    }
    
    static __DrawGrid = function (_rect)
    {
        var _color = ReggieGet("viewport", "gridColor");
        var _gml = make_color_rgb(_color[0] * 255, _color[1] * 255, _color[2] * 255);
        var _alpha = _color[3];
        
        var _divisions = 8;
        
        repeat (3)
        {
            if (min(_rect[2], _rect[3]) / _divisions < 64)
            {
                break;
            }
            
            _divisions *= 2;
        }
        
        var _x1 = _rect[0];
        var _y1 = _rect[1];
        var _x2 = _rect[0] + _rect[2];
        var _y2 = _rect[1] + _rect[3];
        
        draw_set_color(_gml);
        
        var _i = 0;
        repeat (_divisions + 1)
        {
            var _t = _i / _divisions;
            var _x = lerp(_x1, _x2, _t);
            var _y = lerp(_y1, _y2, _t);
            
            draw_set_alpha(((_i mod (_divisions div 2)) == 0) ? _alpha : _alpha * 0.4);
            draw_line(_x, _y1, _x, _y2);
            draw_line(_x1, _y, _x2, _y);
            
            _i++;
        }
        
        draw_set_alpha(1);
        draw_set_color(c_white);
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
}