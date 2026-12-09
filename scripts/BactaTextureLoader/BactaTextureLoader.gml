function BactaTextureLoader(_path, _options = undefined) : __BactaClassTask() constructor
{
    __path = _path;
    __options = _options ?? new BactaTextureImportOptions();
    __texture = undefined;
    __textureBuffer = undefined;
    __textureReturned = false;
    __tt = -1;
    
    __isPNG = false;
    
    static GetSteps = function()
    {
        return [
            { label: "Reading image",      run: method(self, __StepRead) },
            { label: "Compressing",        run: method(self, __StepCompress) },
            { label: "Building texture",   run: method(self, __StepBuild) },
        ];
    }
    
    static GetTexture = function()
    {
        __textureReturned = true;
        return __texture;
    }
    
    static Destroy = function()
    {
        __FreeWorking();
        
        if (!__textureReturned && __texture != undefined)
        {
            __texture.Destroy();
        }
        
        __texture = undefined;
    }
    
    static __StepRead = __BactaTextureLoaderStepRead;
    static __StepCompress = __BactaTextureLoaderStepCompress;
    static __StepBuild = __BactaTextureLoaderStepBuild;
    static __FreeWorking = __BactaTextureLoaderFreeWorking;
}