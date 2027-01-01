function AppMaterialInspector() : AppInspector("Material") constructor
{
    __bits = BactaMaterialGetBits();
    __material = undefined;
    __advanced = false;
    __textureItems = [ "None" ];
    __textureSource = undefined;
    __textureItemsCount = -1;
    __layerSet = 0;
    __scrollSet = 0;
    
    __camera = undefined;
    __renderer = undefined;
    __view = undefined;
    __shown = undefined;
    __revision = -1;
    __viewportReturn = {  };
    
    static __uvSetItems = [ "UV Set 1", "UV Set 2", "UV Set 3", "UV Set 4" ];
    static __layerItems = [ "Base", "Layer 1", "Layer 2", "Layer 3" ];
    static __scrollItems = [ "Scroll 1", "Scroll 2", "Scroll 3", "Scroll 4" ];
    
    static __layerBlendNames = [ "Off", "Disabled", "Over", "Add", "Subtract", "Multiply" ];
    static __layerBlendValues = [ 0xFF, 0, 1, 2, 3, 4 ];
    
    static __scrollTypeNames = [ "None", "Linear", "Sine", "Cosine" ];
    static __scrollTypeValues = [ BACTA_SCROLL_NONE, BACTA_SCROLL_LINEAR, BACTA_SCROLL_SINE, BACTA_SCROLL_COSINE ];
    
    static __blendModeNames = [ "Opaque", "Alpha Blend", "Additive", "Darken", "Cut-out", "Depth Only" ];
    static __blendModeValues = [ 0, 1, 2, 3, 10, 13 ];
    static __cullNames = [ "Back Faces", "Front Faces", "None" ];
    static __cullValues = [ 0, 1, 2 ];
    static __alphaTestNames = [ "Off", "Above Reference", "Above Zero" ];
    static __alphaTestValues = [ 1, 5, 2 ];
    static __addressNames = [ "Wrap", "Clamp", "Mirror", "Border" ];
    static __addressValues = [ 0, 1, 2, 3 ];
    
    static __zmodeNames = [ "Test and Write", "Test Only", "Write Only", "Off" ];
    static __zmodeValues = [ 0, 1, 2, 3 ];
    
    static __surfaceItems = [
        [ "Smooth", undefined ],
        [ "Normal Map", "SURFACE_NORMAL_MAP" ],
        [ "Parallax Map", "SURFACE_PARALLAX_MAP" ],
    ];
    
    static __lightingItems = [
        [ "Lambert", undefined ],
        [ "Phong", "LIGHTING_PHONG" ],
        [ "Anisotropic", "LIGHTING_ANISO" ],
        [ "Environment", "LIGHTING_ENVMAP" ],
        [ "Gooch", "LIGHTING_GOOCH" ],
    ];
    
    static __reflectionItems = [
        [ "None", undefined ],
        [ "Shine Map", "PS2_SHINEMAP" ],
        [ "Environment Map", "ENVMAP_CUBE" ],
    ];
    
    #region Render
    
    static __Get = function (_model, _index)
    {
        return _model.GetMaterial(_index);
    }
    
    static __Render = function (_model, _material)
    {
        __material = _material;
        __advanced = ReggieGet("interface", "advancedMaterialEditing");
        
        __RenderPreview(_model, _material);
        ImGuiSpacing();
        
        if (ImGuiBeginChild("MaterialEditor", 0, -1, ImGuiChildFlags.Border, ImGuiWindowFlags.AlwaysVerticalScrollbar))
        {
            __RenderEditor();
        }
        
        ImGuiEndChild();
    }
    
    static __RenderEditor = function ()
    {
        UICategory("General", __CategoryGeneral, true);
        UICategory("Texture Layers", __CategoryLayers, true);
        UICategory("Normal Mapping", __CategorySurface);
        UICategory("Lighting", __CategoryLighting);
        UICategory("Specular & Reflections", __CategoryReflections);
        UICategory("Transparency", __CategoryTransparency);
        UICategory("UV Scrolling", __CategoryScrolling);
        
        if (__advanced)
        {
            UICategory("Effects", __CategoryEffects);
            UICategory("Lightmap", __CategoryLightmap);
            UICategory("Vertex Format", __CategoryVertexFormat);
            UICategory("Raw", __CategoryRaw);
        }
        
        UICategory("Used By", __CategoryUsers, true);
    }
    
    static __RenderPreview = function (_model, _material)
    {
        __Create();
        
        if (_material != __shown || BactaModelGetRevision() != __revision)
        {
            __shown = _material;
            __revision = BactaModelGetRevision();
            __PushPreview(_model);
        }
        
        var _size = ImGuiGetContentRegionAvailX();
        
        if (ImGuiBeginChild("MaterialPreview", 0, _size, ImGuiChildFlags.Border))
        {
            UIViewport(__view.GetSurface(), 0, 0, __viewportReturn);
            
            __camera.Orbit(0.5, 0);
            __view.Resize(__viewportReturn.width, __viewportReturn.height);
            __view.Render();
        }
        
        ImGuiEndChild();
    }
    
    static __PushPreview = function (_model)
    {
        var _sphere = CalicoPreviewSphereGet();
        
        __renderer.FlushStatic();
        __renderer.PushStaticItem({
            model: _model,
            material: __shown,
            vertexBuffer: _sphere.vertexBuffer,
            indexBuffer: _sphere.indexBuffer,
        });
    }
    
    static __Create = function ()
    {
        if (__view != undefined)
        {
            return;
        }
        
        __camera = new CalicoCamera();
        __camera.Frame([-0.65, -0.65, -0.65], [0.65, 0.65, 0.65]);
        __camera.__yaw = 0;
        __camera.__pitch = 0;
        
        __renderer = new CalicoRenderer(__camera);
        
        __view = new CalicoView();
        __view.SetRenderer(__renderer);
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
    
    #endregion
    
    #region Categories
    
    static __CategoryGeneral = function ()
    {
        var _name = UIRowText("Name", __material.name);
        
        if (UIChanged())
        {
            __Apply({ name: _name });
        }
        
        __Color3("Diffuse", [ "colorR", "colorG", "colorB" ]);
        __Float("Opacity", "opacity", 0.01, 0, 1);
        
        if (__BeginAdvanced())
        {
            var _override = __Bool("Override Sort Order", "sortOverride");
            
            UIDependentBegin(_override);
            __Int("Sort Priority", "sortPriority", -32768, 32767);
            UIDependentEnd();
            
            __EndAdvanced();
        }
    }
    
    static __CategoryLayers = function ()
    {
        __FieldEnum("Address U", "renderState", "ADDRESS_U", __addressNames, __addressValues);
        __FieldEnum("Address V", "renderState", "ADDRESS_V", __addressNames, __addressValues);
        
        __layerSet = UIRowCombo("Layer", __layerSet, __layerItems);
        
        if (__layerSet == 0)
        {
            __LayerBase();
        }
        else
        {
            __Layer(__layerSet);
        }
    }
    
    static __LayerBase = function ()
    {
        ImGuiBeginDisabled(true);
        UIRowCheckbox("Enabled", true);
        UIRowCombo("Blend Mode", 0, [ "Base" ]);
        ImGuiEndDisabled();
        
        __Texture("Texture", "texture");
        
        ImGuiBeginDisabled(true);
        UIRowCombo("UV Set", 0, __uvSetItems);
        ImGuiEndDisabled();
        
        __Color32("Color", "layer0Color");
        __Float("Opacity", "layer0Alpha", 0.01, 0, 1);
        
        if (__BeginAdvanced())
        {
            __Float("Mip Bias", "layer0LodBias");
            __EndAdvanced();
        }
    }
    
    static __Layer = function (_n)
    {
        var _enabled = __Flag("Enabled", $"LAYER{_n}");
        
        UIDependentBegin(_enabled);
        
        var _blend = __ValueEnum("Blend Mode", $"layer{_n}Blend", __layerBlendNames, __layerBlendValues);
        
        UIDependentBegin(_blend != 0xFF);
        __Texture("Texture", $"layer{_n}Texture");
        __UVSet("UV Set", $"uvLayer{_n}");
        __Color32("Color", $"layer{_n}Color");
        __Float("Opacity", $"layer{_n}Alpha", 0.01, 0, 1);
        UIDependentEnd();
        
        UIDependentEnd();
        
        if (__BeginAdvanced())
        {
            UIDependentBegin(_enabled && _blend != 0xFF);
            __Float("Mip Bias", $"layer{_n}LodBias");
            UIDependentEnd();
            
            __EndAdvanced();
        }
    }
    
    static __CategorySurface = function ()
    {
        var _type = __FlagEnum("Type", __surfaceItems);
        
        UIDependentBegin(_type != 0);
        __Texture("Texture", "surfaceTexture");
        __UVSet("UV Set", "uvSurface");
        __Float("Strength", "normalStrength");
        UIDependentEnd();
        
        UIDependentBegin(_type == 2);
        __Float("Parallax Scale", "parallaxScale", 0.001);
        __Float("Parallax Bias", "parallaxBias", 0.001);
        UIDependentEnd();
        
        UIGroupBegin("Second Map");
        ImGuiTextDisabled("Blended in by Layer 1's alpha");
        
        UIDependentBegin(_type != 0);
        var _second = (__Texture("Texture", "surface2Texture") != -1);
        
        UIDependentBegin(_second);
        __Float("Strength", "normalStrength2");
        UIDependentEnd();
        
        UIDependentEnd();
        UIGroupEnd();
        
        if (__BeginAdvanced())
        {
            UIDependentBegin(_type != 0);
            __Float("Mip Bias", "surfaceLodBias");
            UIDependentEnd();
            
            UIDependentBegin(_type != 0 && _second);
            __Float("Second Mip Bias", "surface2LodBias");
            UIDependentEnd();
            
            __Float("Fractal Height", "surface2P1");
            __Float("Fractal Specular", "surface2P2");
            __Raw("Bitangent Flip", "bitangentFlip");
            
            UIGroupBegin("Vertex Normal Map");
            var _vertexNormal = __Flag("Enabled", "VTF_SURFACE_NORMAL_MAP");
            
            UIDependentBegin(_vertexNormal);
            __Texture("Texture", "vtfNormalTexture");
            __UVSet("UV Set", "uvDetail");
            __Float("Strength", "vtfNormal");
            __Float("Mip Bias", "vtfNormalLodBias");
            UIDependentEnd();
            
            UIGroupEnd();
            __EndAdvanced();
        }
    }
    
    static __CategoryLighting = function ()
    {
        var _lighting = __FlagEnum("Model", __lightingItems);
        
        __Color32("Ambient Color", "ambientColor");
        __Flag("Unlit", "PRELIT");
        __Flag("Edge Lighting", "EDGE_LIGHTING");
        
        UIGroupBegin("Specular");
        
        UIDependentBegin(_lighting == 1 || _lighting == 2);
        __Color32("Color", "specularColor");
        __Float("Exponent", "specularExponent", 0.1);
        UIDependentEnd();
        
        UIDependentBegin(_lighting == 2);
        __Flag("Flip Aniso Direction", "ANISO_FLIP");
        UIDependentEnd();
        
        UIGroupEnd();
        
        UIGroupBegin("Environment");
        var _environment = (__Texture("Environment Map", "diffenvTexture") != -1);
        
        UIDependentBegin(_environment && _lighting == 3);
        __Float("Intensity", "diffenvP0", 0.01);
        UIDependentEnd();
        
        UIDependentBegin(_environment);
        var _environmentSpecular = __Flag("Specular", "DIFFUSE_ENV_SPECULAR", "shaderFlags2");
        UIDependentEnd();
        
        UIDependentBegin(_environment && _environmentSpecular);
        __Float("Specular Strength", "diffenvP1", 0.01);
        var _environmentFresnel = __Flag("Fresnel", "DIFFUSE_ENV_FRESNEL", "shaderFlags2");
        UIDependentEnd();
        
        UIDependentBegin(_environment && _environmentSpecular && _environmentFresnel);
        __Float("Fresnel Base", "diffenvP2", 0.01, 0, 1);
        __Float("Fresnel Power", "diffenvP3", 0.01);
        UIDependentEnd();
        
        UIGroupEnd();
        
        UIGroupBegin("Glow");
        var _glow = __Flag("Enabled", "GLOW_OUTPUT");
        
        UIDependentBegin(_glow);
        __Color32("Color", "glowColor");
        __Float("Amount", "glow");
        UIDependentEnd();
        
        UIGroupEnd();
        
        if (__BeginAdvanced())
        {
            UIDependentBegin(_lighting == 4);
            __Float("Gooch Rim Size", "goochP0");
            __Float("Gooch Rim Intensity", "goochP1");
            __Float("Gooch Specular Bump", "goochP2");
            UIDependentEnd();
            
            __EndAdvanced();
        }
    }
    
    static __CategoryReflections = function ()
    {
        var _reflection = __FlagEnum("Reflection", __reflectionItems);
        
        UIDependentBegin(_reflection == 1);
        __Texture("Shine Map", "shineTexture");
        UIDependentEnd();
        
        UIDependentBegin(_reflection == 2);
        __Texture("Environment Map", "envmapTexture");
        __Float("Strength", "envmapP1", 0.01);
        UIDependentEnd();
        
        __Float("Reflection Power", "reflectionPower", 0.01, 0, 1);
        
        UIGroupBegin("Specular Map");
        var _specularMap = (__Texture("Texture", "specularTexture") != -1);
        
        UIDependentBegin(_specularMap);
        __UVSet("UV Set", "uvSpecular");
        UIDependentEnd();
        
        UIGroupEnd();
        
        UIGroupBegin("Fresnel");
        var _fresnel = __Flag("Enabled", "FRESNEL");
        
        UIDependentBegin(_fresnel);
        __Float("Multiplier", "fresnelMul");
        __Float("Power", "fresnelCoeff");
        UIDependentEnd();
        
        UIGroupEnd();
        
        if (__BeginAdvanced())
        {
            UIDependentBegin(_reflection == 2);
            __Flag("Use Level Cube", "ENVMAP_GLOBAL", "textureFlags");
            __Float("Lighting Influence", "envmapP0", 0.01, 0, 1);
            __Float("HDR Alpha", "envmapP2", 0.01);
            __Float("Rotation X", "envRotationX", 0.1);
            __Float("Rotation Y", "envRotationY", 0.1);
            __Float("Rotation Z", "envRotationZ", 0.1);
            UIDependentEnd();
            
            UIDependentBegin(_specularMap);
            __Float("Specular Mip Bias", "specularLodBias");
            UIDependentEnd();
            
            UIGroupBegin("Second Specular");
            var _specular2 = __Flag("Enabled", "SPECULAR2");
            
            UIDependentBegin(_specular2);
            __Texture("Texture", "specular2Texture");
            __Color32("Color", "specular2Color");
            __Float("Mip Bias", "specular2LodBias");
            UIDependentEnd();
            
            UIGroupEnd();
            __EndAdvanced();
        }
    }
    
    static __CategoryTransparency = function ()
    {
        var _layout = __bits.renderState;
        
        var _blend = __FieldEnum("Blend Mode", "renderState", "BLEND", __blendModeNames, __blendModeValues);
        __FieldEnum("Culling", "renderState", "CULL", __cullNames, __cullValues);
        __FieldEnum("Depth Mode", "renderState", "ZMODE", __zmodeNames, __zmodeValues);
        
        var _test = _layout.Get(__material.renderState, "ALPHA_TEST");
        var _current = (_test <= 1) ? 0 : ((_test == 5) ? 1 : 2);
        var _new = UIRowCombo("Alpha Test", _current, __alphaTestNames);
        
        if (UIChanged())
        {
            __Apply(__One("renderState", _layout.Set(__material.renderState, "ALPHA_TEST", __alphaTestValues[_new])));
        }
        
        UIDependentBegin(_new == 1 || _blend == 10);
        __FieldInt("Alpha Reference", "renderState", "ALPHA_REF", 0, 255);
        UIDependentEnd();
        
        if (__BeginAdvanced())
        {
            __Flag("Write Alpha", "ALPHA_WRITE", "renderState");
            __Flag("Force Cut-out", "ALPHA_CUTOUT", "vertexFormat");
            __Raw("Render State", "renderState", _layout);
            
            __EndAdvanced();
        }
    }
    
    static __CategoryScrolling = function ()
    {
        __scrollSet = UIRowCombo("Scroll", __scrollSet, __scrollItems);
        
        var _prefix = $"scroll{__scrollSet}";
        var _enable = _prefix + "Enable";
        
        var _on = UIRowCheckbox("Enabled", __material[$ _enable] != 0xFFFFFFFF);
        
        if (UIChanged())
        {
            __Apply(__One(_enable, _on ? 0 : 0xFFFFFFFF));
        }
        
        _on = (__material[$ _enable] != 0xFFFFFFFF);
        
        UIDependentBegin(_on);
        __ScrollAxis("U", _prefix);
        __ScrollAxis("V", _prefix);
        UIDependentEnd();
        
        if (__BeginAdvanced())
        {
            __Raw("Enable Value", _enable);
            __EndAdvanced();
        }
    }
    
    static __ScrollAxis = function (_axis, _prefix)
    {
        UIGroupBegin($"{_axis} Axis");
        
        var _typeField = _prefix + "Type" + _axis;
        var _type = __ValueEnum("Type", _typeField, __scrollTypeNames, __scrollTypeValues);
        var _wave = (_type == BACTA_SCROLL_SINE || _type == BACTA_SCROLL_COSINE);
        
        UIDependentBegin(_type != BACTA_SCROLL_NONE);
        __Float("Speed", _prefix + "Speed" + _axis);
        UITooltip("Units per second for Linear and cycles per second for Sine and Cosine.");
        UIDependentEnd();
        
        UIDependentBegin(_wave);
        __Float("Amplitude", _prefix + "Trig" + _axis);
        UIDependentEnd();
        
        UIGroupEnd();
    }
    
    static __CategoryEffects = function ()
    {
        UIGroupBegin("Refraction");
        var _refraction = __Flag("Enabled", "REFRACTION");
        
        UIDependentBegin(_refraction);
        __Color32("Color", "refractionColor");
        __Float("Index", "refractionIndex");
        __Float("Opacity", "refractionAlpha", 0.01, 0, 1);
        UIDependentEnd();
        
        UIGroupEnd();
        
        UIGroupBegin("Vertex Effects");
        __Flag("Water", "WATER");
        __Flag("Refracted Glass", "REFRACTED_GLASS");
        __Flag("Plant", "PLANT");
        __Flag("Plant 2", "PLANT2", "shaderFlags2");
        UIGroupEnd();
        
        UIGroupBegin("Dapple");
        var _dapple = __Flag("Enabled", "DAPPLE");
        
        UIDependentBegin(_dapple);
        __Float("Limit", "dappleLimit", 1);
        UIDependentEnd();
        
        UIGroupEnd();
        
        UIGroupBegin("Fractal");
        var _fractal = __Flag("Enabled", "FRACTAL");
        
        UIDependentBegin(_fractal);
        __Float("Parameter 1", "fractalP0");
        __Float("Parameter 2", "fractalP1");
        __Float("Parameter 3", "fractalP2");
        __Float("Parameter 4", "fractalP3");
        UIDependentEnd();
        
        UIGroupEnd();
        
        UIGroupBegin("Car Paint");
        var _carPaint = __Flag("Enabled", "PLANT2_OR_CARPAINT");
        
        UIDependentBegin(_carPaint);
        __Color32("Tint 1", "carpaintTint1");
        __Color32("Tint 2", "carpaintTint2");
        __Color32("Tint 3", "carpaintTint3");
        __Float("Parameter 1", "carpaintP0");
        __Float("Parameter 2", "carpaintP1");
        UIDependentEnd();
        
        UIGroupEnd();
        
        UIGroupBegin("Effect Parameters");
        __Float("FX 1", "fx1");
        __Float("FX 2", "fx2");
        __Float("FX 3", "fx3");
        __Float("FX 4", "fx4");
        UIGroupEnd();
        
        UIGroupBegin("Vertex Displacement");
        var _displacement = __Flag("Enabled", "VERTEX_FETCH_DISPLACEMENT");
        
        UIDependentBegin(_displacement);
        __Texture("Texture", "vertexFetchTexture");
        __Float("Height", "vtfHeight");
        __Float("Offset", "vtfOffset");
        UIDependentEnd();
        
        UIGroupEnd();
    }
    
    static __CategoryLightmap = function ()
    {
        var _lightmap = __Flag("Enabled", "LIGHTMAP");
        
        UIDependentBegin(_lightmap);
        __Flag("Smooth", "LIGHTMAP_SMOOTH");
        __UVSet("UV Set", "uvLightmap");
        __Float("Offset 1", "lightmapOffset0");
        __Float("Offset 2", "lightmapOffset1");
        __Float("Offset 3", "lightmapOffset2");
        __Float("Offset 4", "lightmapOffset3");
        UIDependentEnd();
    }
    
    static __CategoryVertexFormat = function ()
    {
        if (ImGuiBeginChild("VertexFormat", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY))
        {
            __VertexAttribute("Position", "float3", BACTA_VERTEX_POSITION, "Always written", true);
            
            var _i = 0;
            repeat (4)
            {
                __VertexUVSet(_i);
                _i++;
            }
            
            __VertexAttribute("Normal", "snorm4", BACTA_VERTEX_NORMAL, "Vertex normals needed for lighting");
            __VertexAttribute("Tangent", "unorm4", BACTA_VERTEX_TANGENT, "Vertex tangents needed for normal and parallax mapping");
            __VertexAttribute("Color Set 1", "unorm4", BACTA_VERTEX_COLOR0, "Tints the base layer");
            __VertexAttribute("Color Set 2", "unorm4", BACTA_VERTEX_COLOR1, "Layers 1 to 3 take their alpha from it");
            __VertexAttribute("Blend Indices", "ubyte4", BACTA_VERTEX_BLEND_INDICES, "Which bones each vertex follows needed for skinned meshes");
            __VertexAttribute("Blend Weights", "unorm4", BACTA_VERTEX_BLEND_WEIGHTS, "How much each bone moves the vertex");
            __VertexAttribute("Morphs", "separate", BACTA_VERTEX_MORPHS, "Whether blend shapes are enabled or not, separate from the main vertex format and doesn't add additional bytes");
        }
        
        ImGuiEndChild();
        
        //var _layout = __material.GetVertexLayout();
        
        //ImGuiSpacing();
        //ImGuiTextDisabled($"{_layout.stride} bytes per vertex");
    }
    
    static __CategoryRaw = function ()
    {
        __Raw("Shader Flags", "shaderFlags", __bits.shaderFlags);
        __Raw("Shader Flags 2", "shaderFlags2", __bits.shaderFlags2);
        __Raw("Input Defines", "inputDefines", __bits.inputDefines);
        __Raw("Vertex Format", "vertexFormat", __bits.vertexFormat);
        __Raw("Render State", "renderState", __bits.renderState);
        __Raw("Flags", "flags", __bits.flags);
        __Raw("Render Path", "renderPath");
        __Raw("Material Remap Index", "materialRemap");
    }
    
    static __CategoryUsers = function ()
    {
        var _users = BactaModelGet().GetMaterialUsers(__index);
        var _gameModelItems = AppListItems("gameModel");
        
        if (array_length(_users) == 0)
        {
            ImGuiTextDisabled("Not used by any game model.");
            return;
        }
        
        var _i = 0;
        repeat (array_length(_users))
        {
            var _user = _users[_i];
            
            ImGuiPushID(_i);
            
            if (ImGuiSelectable($"{_gameModelItems[_user.gameModel]}, entry {_user.entry}"))
            {
                AppSelectionSet($"model:gameModel:{_user.gameModel}");
            }
            
            ImGuiPopID();
            _i++;
        }
    }
    
    #endregion
    
    #region Editing
    
    static __Apply = function (_values)
    {
        __edit.Apply("material.set", [ __index ], _values, __SetValues);
    }
    
    static __SetValues = function (_model, _args, _values)
    {
        return _model.SetMaterialValues(_args[0], _values);
    }
    
    static __One = function (_field, _value)
    {
        var _values = {  };
        _values[$ _field] = _value;
        return _values;
    }
    
    #endregion
    
    #region Rows
    
    static __Flag = function (_label, _flag, _word = "shaderFlags")
    {
        var _layout = __bits[$ _word];
        var _value = UIRowCheckbox(_label, _layout.Has(__material[$ _word], _flag));
        UITooltip(_layout.GetField(_flag).description);
        
        if (UIChanged())
        {
            __Apply(__One(_word, _layout.Set(__material[$ _word], _flag, _value)));
        }
        
        return _layout.Has(__material[$ _word], _flag);
    }
    
    static __FlagEnum = function (_label, _items)
    {
        var _layout = __bits.shaderFlags;
        var _flags = __material.shaderFlags;
        var _count = array_length(_items);
        var _names = array_create(_count, "");
        var _current = 0;
        
        var _i = 0;
        repeat (_count)
        {
            _names[_i] = _items[_i][0];
            
            if (_items[_i][1] != undefined && _layout.Has(_flags, _items[_i][1]))
            {
                _current = _i;
            }
            
            _i++;
        }
        
        var _new = UIRowCombo(_label, _current, _names);
        
        if (UIChanged())
        {
            _i = 0;
            repeat (_count)
            {
                if (_items[_i][1] != undefined)
                {
                    _flags = _layout.Set(_flags, _items[_i][1], _i == _new);
                }
                
                _i++;
            }
            
            __Apply({ shaderFlags: _flags });
        }
        
        return _new;
    }
    
    static __FieldEnum = function (_label, _word, _field, _names, _values)
    {
        var _layout = __bits[$ _word];
        var _value = UIRowCombo(_label, array_get_index(_values, _layout.Get(__material[$ _word], _field)), _names);
        
        if (UIChanged())
        {
            __Apply(__One(_word, _layout.Set(__material[$ _word], _field, _values[_value])));
        }
        
        return _layout.Get(__material[$ _word], _field);
    }
    
    static __FieldInt = function (_label, _word, _field, _min, _max)
    {
        var _layout = __bits[$ _word];
        var _value = UIRowInt(_label, _layout.Get(__material[$ _word], _field), 1, _min, _max);
        
        if (UIChanged())
        {
            __Apply(__One(_word, _layout.Set(__material[$ _word], _field, _value)));
        }
    }
    
    static __Bool = function (_label, _field)
    {
        var _value = UIRowCheckbox(_label, __material[$ _field]);
        
        if (UIChanged())
        {
            __Apply(__One(_field, _value));
        }
        
        return __material[$ _field];
    }
    
    static __Float = function (_label, _field, _speed = 0.01, _min = 0, _max = 0)
    {
        var _value = UIRowFloat(_label, __material[$ _field], _speed, _min, _max);
        
        if (UIChanged())
        {
            __Apply(__One(_field, _value));
        }
    }
    
    static __Int = function (_label, _field, _min = 0, _max = 0)
    {
        var _value = UIRowInt(_label, __material[$ _field], 1, _min, _max);
        
        if (UIChanged())
        {
            __Apply(__One(_field, _value));
        }
    }
    
    static __Texture = function (_label, _field)
    {
        var _value = UIRowCombo(_label, __material[$ _field] + 1, __GetTextureItems());
        
        if (UIChanged())
        {
            __Apply(__One(_field, _value - 1));
        }
        
        return __material[$ _field];
    }
    
    static __UVSet = function (_label, _field)
    {
        var _value = UIRowCombo(_label, __material[$ _field] - 1, __uvSetItems);
        
        if (UIChanged())
        {
            __Apply(__One(_field, _value + 1));
        }
    }
    
    static __ValueEnum = function (_label, _field, _names, _values)
    {
        var _value = UIRowCombo(_label, array_get_index(_values, __material[$ _field]), _names);
        
        if (UIChanged())
        {
            __Apply(__One(_field, _values[_value]));
        }
        
        return __material[$ _field];
    }
    
    static __Color32 = function (_label, _field)
    {
        var _value = UIRowColor(_label, BactaFromRGBA32(__material[$ _field]));
        
        if (UIChanged())
        {
            __Apply(__One(_field, BactaToRGBA32(_value)));
        }
    }
    
    static __Color3 = function (_label, _fields)
    {
        var _rgba = [ __material[$ _fields[0]], __material[$ _fields[1]], __material[$ _fields[2]], 1 ];
        var _value = UIRowColor(_label, _rgba, undefined, ImGuiColorEditFlags.NoAlpha);
        
        if (UIChanged())
        {
            var _values = {  };
            
            var _i = 0;
            repeat (3)
            {
                _values[$ _fields[_i]] = _value[_i];
                _i++;
            }
            
            __Apply(_values);
        }
    }
    
    static __Raw = function (_label, _field, _layout = undefined)
    {
        var _value = __material[$ _field];
        var _text = $"0x{BactaToHex(_value)}";
        
        if (_layout != undefined)
        {
            _text += $" {_layout.Describe(_value)}";
        }
        
        UIRowValue(_label, _text);
    }
    
    static __GetTextureItems = function ()
    {
        var _source = AppListItems("texture");
        
        if (_source != __textureSource)
        {
            __textureSource = _source;
            __textureItems = array_create(array_length(_source) + 1, "None");
            array_copy(__textureItems, 1, _source, 0, array_length(_source));
        }
        
        return __textureItems;
    }
    
    static __VertexAttribute = function (_label, _type, _flag, _tooltip, _locked = false)
    {
        var _attributes = __material.vertexAttributes;
        
        var _x = ImGuiGetCursorPosX();
        var _y = ImGuiGetCursorPosY();
        
        ImGuiBeginDisabled(_locked);
        var _value = UIToggleItem(_label, _locked || ((_attributes & _flag) != 0), "icon.checkmark.toggle", _tooltip);
        
        if (UIChanged())
        {
            __Apply({ vertexAttributes: _value ? (_attributes | _flag) : (_attributes & ~_flag) });
        }
        
        ImGuiEndDisabled();
        ImGuiSetCursorPos(_x + 140, _y);
        ImGuiTextDisabled(_type);
    }
    
    static __VertexUVSet = function (_set)
    {
        var _flag = BACTA_VERTEX_UV0 << _set;
        var _attributes = __material.vertexAttributes;
        var _locked = (_set == 0) && (__material.textureIndex != -1);
        var _tooltip = _locked ? "Always written while the material has a base texture." : "UV sets are defined in order, disabling one will disable all that come after it.";
        
        var _x = ImGuiGetCursorPosX();
        var _y = ImGuiGetCursorPosY();
        
        ImGuiBeginDisabled(_locked);
        var _value = UIToggleItem(__uvSetItems[_set], _locked || ((_attributes & _flag) != 0), "icon.checkmark.toggle", _tooltip);
        
        if (UIChanged())
        {
            var _below = (_flag << 1) - BACTA_VERTEX_UV0;
            var _above = BACTA_VERTEX_UV_ALL & ~(_flag - 1);
            
            __Apply({ vertexAttributes: _value ? (_attributes | _below) : (_attributes & ~_above) });
        }
        
        ImGuiEndDisabled();
        ImGuiSetCursorPos(_x + 140, _y);
        ImGuiTextDisabled("float2");
    }
    
    #endregion
    
    #region Structure
    
    static __BeginAdvanced = function ()
    {
        if (!__advanced)
        {
            return false;
        }
        
        UIGroupBegin("Advanced");
        return true;
    }
    
    static __EndAdvanced = function ()
    {
        UIGroupEnd();
    }
    
    #endregion
}