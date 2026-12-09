// Feather disable all

function AppTextureImportModal() : UIModal() constructor
{
    __path = "";
    __width = 0;
    __height = 0;
    
    __format = 0;
    __cubemap = false;
    __mipmaps = true;
    
    static __formatNames = [ "Auto", "DXT1 (No or 1-bit alpha)", "DXT3 (Sharp alpha)", "DXT5 (Smooth alpha)" ];
    static __formatValues = [ TEXTURE_TOOLS_AUTO, TEXTURE_TOOLS_DXT1, TEXTURE_TOOLS_DXT3, TEXTURE_TOOLS_DXT5 ];
    
    static init = function (_path)
    {
        __path = _path;
        __width = 0;
        __height = 0;
        
        var _file = file_bin_open(_path, 0);
        
        if (_file != -1)
        {
            if (file_bin_size(_file) >= 24)
            {
                file_bin_seek(_file, 16);
                
                repeat (4)
                {
                    __width = (__width << 8) | file_bin_read_byte(_file);
                }
                
                repeat (4)
                {
                    __height = (__height << 8) | file_bin_read_byte(_file);
                }
            }
            
            file_bin_close(_file);
        }
    }
    
    static render = function (_width, _height)
    {
        var _size = BactaTextureImportSize(__width, __height, __cubemap);
        
        if (ImGuiBeginChild("Import Texture", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY))
        {
            UIFormBegin(120);
            UIRowValue("File", StashFilenameName(__path));
            UIRowValue("Size", (_size == undefined) ? $"{__width}x{__height}" : $"{__width}x{__height} to {_size[0]}x{_size[1]}");
            __format = UIRowCombo("Compression", __format, __formatNames);
            __cubemap = UIRowCheckbox("Cubemap", __cubemap);
            __mipmaps = UIRowCheckbox("Mipmaps", __mipmaps);
            UIFormEnd();
            
            if (_size == undefined)
            {
                ImGuiPushStyleColor(ImGuiCol.Text, make_color_rgb(255, 96, 96), 1);
                ImGuiTextWrapped("Cubemaps must be a crossed image 4 faces wide and 3 faces high.");
                ImGuiPopStyleColor();
            }
        }
        
        ImGuiEndChild();
        ImGuiSpacing();
        
        var _buttonWidth = 100;
        var _buttonSpacing = 8;
        
        UIAlignCenter(_buttonWidth * 2 + _buttonSpacing);
        
        ImGuiBeginDisabled(_size == undefined);
        
        if (ImGuiButton("Import", _buttonWidth))
        {
            UIModalClose(new BactaTextureImportOptions(__formatValues[__format], __cubemap, __mipmaps));
        }
        
        ImGuiEndDisabled();
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (ImGuiButton("Cancel", _buttonWidth))
        {
            UIModalClose();
        }
    }
}