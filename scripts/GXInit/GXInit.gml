// Feather disable all

function GXInit()
{
    static _system = __GXSystem();
    
    with (_system)
    {
        if (__initialized)
        {
            return true;
        }

        var _info = os_get_info();
        var _device = _info[? "video_d3d11_device"];
        var _context = _info[? "video_d3d11_context"];
        ds_map_destroy(_info);

        if (_device == undefined || _context == undefined)
        {
            __GXTrace("GXInit: GameMaker did not report a D3D11 device. Is the project using the DX11 renderer?");
            return false;
        }

        if (!__GXInit(_device, _context))
        {
            __GXTrace(__GXGetLastError());
            return false;
        }

        __initialized = true;
        return true;
    }
}