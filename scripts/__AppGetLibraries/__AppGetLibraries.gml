// Feather disable all

function __AppGetLibraries()
{
    var _string = $"App: {APP_VERSION} | {APP_DATE}\n";
    
    _string += $"\n--BactaTank--\n";
    _string += $"BactaTank: v{BACTA_VERSION} | {BACTA_DATE}\n";
    _string += $"UI: v{UI_VERSION} | {UI_DATE}\n";
    
    _string += $"\n--Alub--\n";
    _string += $"Argpar: v{ARGPAR_VERSION} | {ARGPAR_DATE}\n";
    _string += $"Cmdr: v{CMDR_VERSION} | {CMDR_DATE}\n";
    _string += $"Cutter: v{CUTTER_VERSION} | {CUTTER_DATE}\n";
    _string += $"GX: v{GX_VERSION} | {GX_DATE}\n";
    _string += $"Launch: v{LAUNCH_VERSION} | {LAUNCH_DATE}\n";
    _string += $"Pane: v{PANE_VERSION} | {PANE_DATE}\n";
    _string += $"Reggie: v{REGGIE_VERSION} | {REGGIE_DATE}\n";
    _string += $"Stash: v{STASH_VERSION} | {STASH_DATE}\n";
    _string += $"TextureTools: v{TEXTURE_TOOLS_VERSION} | {TEXTURE_TOOLS_DATE}\n";
    
    _string += $"\n--Vendors--\n";
    _string += $"DoLater: v{__DO_LATER_VERSION} | {__DO_LATER_DATE} - Juju Adams\n";
    _string += $"ImGM: v{IMGM_VERSION}/v{ImGuiGetVersion()} | {IMGM_EDIT_DATE} - Nommin, knno, Juju Adams, Ocornut\n";
    _string += $"SNAP: v{__SNAP_VERSION} | {__SNAP_DATE} - Juju Adams\n";
    
    return _string;
}