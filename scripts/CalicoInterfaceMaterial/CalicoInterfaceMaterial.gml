// Feather disable all

function CalicoInterfaceMaterial() : CalicoInterface() constructor
{
    static _system = __CalicoSystem();
    static _identity = matrix_build_identity();
    
    __Compile(StashFileGet("shader.nu20"), "NU20 shader");
    
    __format = _system.__previewFormat;
    __boundModel = undefined;
    __boundMaterial = undefined;
    
    GXShaderSetSampler(__shader, "materialSampler", GX_SAMPLER_LINEAR_WRAP);
    GXShaderSetSampler(__shader, "layerSampler", GX_SAMPLER_LINEAR_WRAP);
    GXShaderSetSampler(__shader, "clampSampler", GX_SAMPLER_LINEAR_CLAMP);
    
    static SetFrame = function(_frame)
    {
        __boundModel = undefined;
        __boundMaterial = undefined;
        
        var _scene = _frame.scene;
        
        GXShaderSetUniform(__shader, "viewProjection", _frame.viewProjection);
        GXShaderSetUniform(__shader, "view", _frame.view);
        GXShaderSetUniform(__shader, "time", _frame.time);
        GXShaderSetUniform(__shader, "colorFactor", _scene.colorFactor);
        GXShaderSetUniform(__shader, "tint", _scene.tint);
        GXShaderSetUniform(__shader, "sceneAmbient", _scene.sceneAmbient);
        GXShaderSetUniform(__shader, "shineMatrix", _scene.shineMatrix);
        GXShaderSetUniform(__shader, "lightDir0", _scene.lightDir0);
        GXShaderSetUniform(__shader, "lightDir1", _scene.lightDir1);
        GXShaderSetUniform(__shader, "lightDir2", _scene.lightDir2);
        GXShaderSetUniform(__shader, "lightColor0", _scene.lightColor0);
        GXShaderSetUniform(__shader, "lightColor1", _scene.lightColor1);
        GXShaderSetUniform(__shader, "lightColor2", _scene.lightColor2);
        GXShaderSetUniform(__shader, "ignoreVertexColor", _scene.ignoreVertexColor);
    }
    
    static SetMaterial = function(_model, _material)
    {
        if (_model == __boundModel && _material == __boundMaterial)
        {
            return;
        }
        
        __boundModel = _model;
        __boundMaterial = _material;
        
        var _cache = _material[$ "__calicoCache"];
        
        if (_cache == undefined || _cache.revision != BactaModelGetRevision() || _cache.model != _model)
        {
            _cache = __BuildMaterialCache(_model, _material);
            _material.__calicoCache = _cache;
        }
        
        GXShaderSetRenderState(__shader, _cache.renderState);
        GXShaderSetSampler(__shader, "layerSampler", _cache.sampler);
        
        var _uniforms = _cache.uniforms;
        
        var _i = 0;
        repeat (array_length(_uniforms) div 2)
        {
            GXShaderSetUniform(__shader, _uniforms[_i], _uniforms[_i + 1]);
            _i += 2;
        }
        
        var _textures = _cache.textures;
        
        _i = 0;
        repeat (array_length(_textures) div 3)
        {
            var _texture = _model.GetTexture(_textures[_i + 1]);
            var _handle = (_textures[_i + 2] == CALICO_FALLBACK_CUBE) ? CalicoTextureGetCubeHandle(_texture) : CalicoTextureGetHandle(_texture, _textures[_i + 2] == CALICO_FALLBACK_TEXTURE_BLACK);
            
            GXShaderSetTexture(__shader, _textures[_i], _handle);
            _i += 3;
        }
    }
    
    static __BuildMaterialCache = function(_model, _material)
    {
        var _stages = __CalicoMaterialStages(_model, _material);
        
        var _glow = BactaFromRGBA32(_material.glowColor);
        _glow[3] = _material.glow;
        
        return {
            revision: BactaModelGetRevision(),
            model: _model,
            renderState: __CalicoMaterialRenderState(_material),
            sampler: __CalicoMaterialSampler(_material),
            
            uniforms: [
                "stages", _stages.stages,
                "combineOps", _stages.combineOps,
                "layerTextured", _stages.layerTextured,
                "layerUVSets", _stages.layerUVSets,
                "layerAlpha", _stages.layerAlpha,
                "options", _stages.options,
                "alpha", _stages.alpha,
                "materialColor", [ _material.colorR, _material.colorG, _material.colorB, 1 ],
                "layerDiffuse0", BactaFromRGBA32(_material.layer0Color),
                "layerDiffuse1", BactaFromRGBA32(_material.layer1Color),
                "layerDiffuse2", BactaFromRGBA32(_material.layer2Color),
                "layerDiffuse3", BactaFromRGBA32(_material.layer3Color),
                "layerOpacities", [ _material.layer0Alpha, _material.layer1Alpha, _material.layer2Alpha, _material.layer3Alpha ],
                "specularParams", [ _material.specularExponent, _material.reflectionPower, _material.fresnelMul, _material.fresnelCoeff ],
                "specularColor", BactaFromRGBA32(_material.specularColor),
                "ambientColor", BactaFromRGBA32(_material.ambientColor),
                "incandescentGlow", _glow,
                "goochParams", [ _material.goochP0, _material.goochP1, _material.goochP2, 0 ],
                "surface", _stages.surface,
                "surfaceParams", [ _material.normalStrength, _material.normalStrength2, _material.parallaxScale, _material.parallaxBias ],
                "surface2", _stages.surface2,
                "surfaceParams2", [ _material.normalStrength2, 0, 0, 0 ],
                "specular2Color", BactaFromRGBA32(_material.specular2Color),
                "envmapParams", [ _material.envmapP0, _material.envmapP1, _material.envmapP2, 0 ],
                "scrollEnable", [
                    (_material.scroll0Enable != 0xFFFFFFFF) ? 1 : 0,
                    (_material.scroll1Enable != 0xFFFFFFFF) ? 1 : 0,
                    (_material.scroll2Enable != 0xFFFFFFFF) ? 1 : 0,
                    (_material.scroll3Enable != 0xFFFFFFFF) ? 1 : 0,
                ],
                "scrollType01", [ _material.scroll0TypeU, _material.scroll0TypeV, _material.scroll1TypeU, _material.scroll1TypeV ],
                "scrollType23", [ _material.scroll2TypeU, _material.scroll2TypeV, _material.scroll3TypeU, _material.scroll3TypeV ],
                "scroll0", [ _material.scroll0SpeedU, _material.scroll0SpeedV, _material.scroll0TrigU, _material.scroll0TrigV ],
                "scroll1", [ _material.scroll1SpeedU, _material.scroll1SpeedV, _material.scroll1TrigU, _material.scroll1TrigV ],
                "scroll2", [ _material.scroll2SpeedU, _material.scroll2SpeedV, _material.scroll2TrigU, _material.scroll2TrigV ],
                "scroll3", [ _material.scroll3SpeedU, _material.scroll3SpeedV, _material.scroll3TrigU, _material.scroll3TrigV ],
                "blendMode", [ (_model.GetVersion() >= BACTA_NU20_FORMAT_4) ? 1 : 0, 0, 0, 0 ],
                "diffenv", _stages.diffenv,
                "diffenvParams", [ _material.diffenvP0, _material.diffenvP1, _material.diffenvP2, _material.diffenvP3 ],
            ],
            
            textures: [
                "surfaceTexture", _material.surfaceTexture, CALICO_FALLBACK_TEXTURE,
                "surface2Texture", _material.surface2Texture, CALICO_FALLBACK_TEXTURE,
                "specular2Texture", _material.specular2Texture, CALICO_FALLBACK_TEXTURE,
                "envmapTexture", _material.envmapTexture, CALICO_FALLBACK_CUBE,
                "diffenvTexture", _material.diffenvTexture, CALICO_FALLBACK_CUBE,
                "shineTexture", _material.shineTexture, CALICO_FALLBACK_TEXTURE_BLACK,
                "layer0Texture", _material.texture, CALICO_FALLBACK_TEXTURE,
                "layer1Texture", _material.layer1Texture, CALICO_FALLBACK_TEXTURE,
                "layer2Texture", _material.layer2Texture, CALICO_FALLBACK_TEXTURE,
                "layer3Texture", _material.layer3Texture, CALICO_FALLBACK_TEXTURE,
                "specularTexture", _material.specularTexture, CALICO_FALLBACK_TEXTURE,
            ],
        };
    }
    
    static DrawMesh = function(_mesh, _world, _skin = undefined, _shapes = true)
    {
        static _options = [ 0, 0, 0, 0 ];
        
        var _gpu = _mesh.__gpu;
        
        if (_gpu == undefined)
        {
            return;
        }
        
        var _deltas = _shapes ? _mesh[$ "__shapeDeltas"] : undefined;
        
        _options[0] = (_deltas != undefined) ? 1 : 0;
        _options[1] = (_skin != undefined) ? 1 : 0;
        
        GXShaderSetUniform(__shader, "world", _world);
        GXShaderSetUniform(__shader, "drawOptions", _options);
        
        if (_deltas != undefined)
        {
            GXShaderSetUniform(__shader, "shapeDeltas", _deltas);
        }
        
        if (_skin != undefined)
        {
            GXShaderSetUniform(__shader, "skinMatrices", _skin);
        }
        
        GXDrawIndexed(__shader, __format, _gpu.vertexBuffer, _gpu.indexBuffer, GX_PRIMITIVE_TRIANGLE_STRIP);
    }
    
    static DrawItem = function(_item)
    {
        static _options = [ 0, 0, 0, 0 ];
        
        SetMaterial(_item.model, _item.material);
        
        GXShaderSetUniform(__shader, "world", _item[$ "matrix"] ?? _identity);
        GXShaderSetUniform(__shader, "drawOptions", _options);
        GXDrawIndexed(__shader, __format, _item.vertexBuffer, _item.indexBuffer, _item[$ "primitive"] ?? GX_PRIMITIVE_TRIANGLE_LIST);
    }
    
    static __GetTexture = function(_model, _index)
    {
        return CalicoTextureGetHandle(_model.GetTexture(_index));
    }
    
    static __GetCubeTexture = function(_model, _index)
    {
        return CalicoTextureGetCubeHandle(_model.GetTexture(_index));
    }
    
    static Destroy = __Destroy;
}