// Feather disable all

function __CalicoMaterialStages(_model, _material)
{
    static _bits = BactaMaterialGetBits();
    
    var _flags = _bits.shaderFlags;
    var _value = _material.shaderFlags;
    var _textureCount = _model.GetTextureCount();
    var _vertexFormat = _material.GetVertexFormat();
    
    // Lighting stage
    var _gooch = _flags.Has(_value, "LIGHTING_GOOCH");
    var _envmapLighting = _flags.Has(_value, "LIGHTING_ENVMAP");
    var _aniso = _flags.Has(_value, "LIGHTING_ANISO");
    var _phong = _flags.Has(_value, "LIGHTING_PHONG");
    var _prelight = false;
    var _lighting = CALICO_LIGHTING_LAMBERT;
    
    if (_flags.Has(_value, "PRELIT"))
    {
        if (!_flags.Has(_value, "LIGHTMAP"))
        {
            _lighting = CALICO_LIGHTING_DISABLE;
        }
        else
        {
            _prelight = true;
            
            if (_gooch || _envmapLighting)
            {
                _lighting = CALICO_LIGHTING_DISABLE;
            }
            else if (_aniso)
            {
                _lighting = CALICO_LIGHTING_ANISO;
            }
            else if (_phong)
            {
                _lighting = CALICO_LIGHTING_PHONG;
            }
        }
    }
    else if (_gooch)
    {
        _lighting = CALICO_LIGHTING_GOOCH;
    }
    else if (_envmapLighting)
    {
        _lighting = CALICO_LIGHTING_ENVMAP;
    }
    else if (_aniso)
    {
        _lighting = CALICO_LIGHTING_ANISO;
    }
    else if (_phong)
    {
        _lighting = CALICO_LIGHTING_PHONG;
    }
    
    // Diffuse environment lighting
    var _diffenvTexture = _model.GetTexture(_material.diffenvTexture);
    var _diffenvValid = (_diffenvTexture != undefined && _diffenvTexture.cubemap);
    var _flags2 = _bits.shaderFlags2;
    var _value2 = _material.shaderFlags2;
    var _diffuseEnv = _diffenvValid && _flags.Has(_value, "LIGHTING_ENVMAP");
    var _diffuseEnvSpecular = _diffenvValid && _flags2.Has(_value2, "DIFFUSE_ENV_SPECULAR");
    var _diffuseEnvFresnel = _diffuseEnvSpecular && _flags2.Has(_value2, "DIFFUSE_ENV_FRESNEL");
    
    // Reflectivity
    var _envmap = _flags.Has(_value, "ENVMAP_CUBE") || _flags.Has(_value, "REFRACTED_GLASS") || _flags.Has(_value, "UNKNOWN_DEFINE_30") || _flags.Has(_value, "PS2_SHINEMAP");
    var _reflectivity = CALICO_REFLECTIVITY_NONE;
    
    if (_envmap || _phong || _aniso || _diffuseEnvSpecular)
    {
        var _specularTexture = _material.specularTexture;
        _reflectivity = (_specularTexture >= 0 && _specularTexture < _textureCount) ? CALICO_REFLECTIVITY_MAP : CALICO_REFLECTIVITY_COLOR;
    }
    
    var _fresnel = (_reflectivity != CALICO_REFLECTIVITY_NONE || _flags.Has(_value, "REFRACTION")) && _flags.Has(_value, "FRESNEL");
    
    // environment map
    var _envmapStage = 0;
    
    if (_flags.Has(_value, "ENVMAP_CUBE") || _flags.Has(_value, "REFRACTED_GLASS") || _flags.Has(_value, "UNKNOWN_DEFINE_30"))
    {
        _envmapStage = 1;
    }
    else if (_flags.Has(_value, "PS2_SHINEMAP"))
    {
        _envmapStage = 3;
    }
    
    // Layers
    var _textures = [ _material.texture, _material.layer1Texture, _material.layer2Texture, _material.layer3Texture ];
    var _blends = [ 5, _material.layer1Blend, _material.layer2Blend, _material.layer3Blend ];
    var _uvSets = [ 1, _material.uvLayer1, _material.uvLayer2, _material.uvLayer3 ];
    var _alphaCount = _bits.vertexFormat.Get(_vertexFormat, "COLOR1");
    
    var _combineOps = [ 5, -1, -1, -1 ];
    var _layerTextured = [ 0, 0, 0, 0 ];
    var _layerUVSets = [ 0, 0, 0, 0 ];
    var _layerAlpha = [ 0, 0, 0, 0 ];
    
    var _n = 0;
    repeat (4)
    {
        if (_n > 0 && _flags.Has(_value, $"LAYER{_n}") && _blends[_n] != 0xFF)
        {
            _combineOps[_n] = _blends[_n];
        }
        
        _layerTextured[_n] = (_textures[_n] >= 0 && _textures[_n] < _textureCount) ? 1 : 0;
        _layerUVSets[_n] = clamp(_uvSets[_n] - 1, 0, 3);
        _layerAlpha[_n] = (_n > 0 && _alphaCount >= _n) ? 1 : 0;
        
        _n++;
    }
    
    // Surface
    var _surfaceTexture = _model.GetTexture(_material.surfaceTexture);
    var _surfaceType = 0;
    
    if (_surfaceTexture != undefined)
    {
        if (_flags.Has(_value, "SURFACE_PARALLAX_MAP"))
        {
            _surfaceType = 2;
        }
        else if (_flags.Has(_value, "SURFACE_NORMAL_MAP"))
        {
            _surfaceType = 1;
        }
    }
    
    var _swizzle = (_surfaceTexture == undefined || __BactaTextureGetFourCC(_surfaceTexture) != "DXT1");
    
    var _renderState = _bits.renderState;
    var _blend = _renderState.Get(_material.renderState, "BLEND");
    var _alphaTest = 0;
    var _alphaRef = 0;
    
    if (_bits.vertexFormat.Has(_material.vertexFormat, "ALPHA_CUTOUT"))
    {
        _alphaTest = 1;
        _alphaRef = 2;
    }
    else
    {
        var _test = _renderState.Get(_material.renderState, "ALPHA_TEST");
        
        if (_test == 5)
        {
            _alphaTest = 1;
            _alphaRef = _renderState.Get(_material.renderState, "ALPHA_REF");
        }
        else if (_test > 1)
        {
            _alphaTest = 1;
        }
    }
    
    if (_blend == 10)
    {
        _alphaTest = 2;
        _alphaRef = _renderState.Get(_material.renderState, "ALPHA_REF");
    }
    
    // second surface type
    var _surface2Index = _material.surface2Texture;
    var _surface2Type = 0;
    
    if (_surface2Index >= 0 && _surface2Index < _textureCount)
    {
        if (_flags.Has(_value, "SURFACE_PARALLAX_MAP"))
        {
            _surface2Type = 2;
        }
        else if (_flags.Has(_value, "SURFACE_NORMAL_MAP"))
        {
            _surface2Type = 1;
        }
    }
    
    var _specular2 = CALICO_REFLECTIVITY_NONE;
    
    if (_reflectivity != CALICO_REFLECTIVITY_NONE && _flags.Has(_value, "SPECULAR2"))
    {
        var _specular2Index = _material.specular2Texture;
        _specular2 = (_specular2Index >= 0 && _specular2Index < _textureCount) ? CALICO_REFLECTIVITY_MAP : CALICO_REFLECTIVITY_COLOR;
    }
    
    return {
        stages: [ _lighting, _reflectivity, _fresnel ? 1 : 0, _prelight ? 1 : 0 ],
        combineOps: _combineOps,
        layerTextured: _layerTextured,
        layerUVSets: _layerUVSets,
        layerAlpha: _layerAlpha,
        surface: [
            _surfaceType,
            _swizzle ? 1 : 0,
            clamp(_material.uvSurface - 1, 0, 3),
            (_material.bitangentFlip != 0) ? -1 : 1,
        ],
        surface2: [ _surface2Type, _specular2, 0, 0 ],
        diffenv: [ _diffuseEnv ? 1 : 0, _diffuseEnvSpecular ? 1 : 0, _diffuseEnvFresnel ? 1 : 0, 0 ],
        alpha: [ _alphaTest, _alphaRef / 255, __CalicoMaterialIsBlended(_material) ? 1 : 0, 0 ],
        options: [
            _bits.vertexFormat.Has(_vertexFormat, "COLOR0") ? 1 : 0,
            clamp(_material.uvSpecular - 1, 0, 3),
            _flags.Has(_value, "ANISO_FLIP") ? 1 : 0,
            _envmapStage,
        ],
    };
}