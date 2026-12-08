// Feather disable all

function CalicoInterface() constructor
{
    __name = "";
    __shader = -1;
    __format = -1;
    
    static __Compile = function(_source, _name)
    {
        __name = _name;
        __shader = GXShaderCreate(_source, "VertexMain", "PixelMain", undefined, _name);
        
        if (__shader == -1)
        {
            __CalicoError($"The {_name} shader didn't compile, see the GX messages");
        }
    }
    
    static IsValid = function()
    {
        return (__shader != -1);
    }
    
    static GetShader = function()
    {
        return __shader;
    }
    
    static GetFormat = function()
    {
        return __format;
    }
    
    static SetFrame = function(_frame)
    {
        
    }
    
    static __Destroy = function()
    {
        if (__shader != -1)
        {
            GXShaderDestroy(__shader);
        }
        
        __shader = -1;
    }
}