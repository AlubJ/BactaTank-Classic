function __UIApplyTheme()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _name = __pendingTheme;
        __currentTheme = _name;
        
        ImGuiStyleColorsDark();
        UIIconsUnload();
        
        var _theme = __themes[$ _name];
        var _themeFields = variable_struct_get_names(_theme);
        
        var _i = 0;
        repeat (array_length(_themeFields))
        {
            var _style = array_get_index(__styleVars, _themeFields[_i]);
            
            if (_style != -1)
            {
                var _styleProperty = _theme[$ _themeFields[_i]];
                
                if (is_array(_styleProperty))
                {
                    ImGuiSetStyleVar(_style, _styleProperty[0], _styleProperty[1]);
                }
                else
                {
                    ImGuiSetStyleVar(_style, _styleProperty);
                }
                
                _i++;
                continue;
            }
            
            var _style = array_get_index(__styleColours, _themeFields[_i]);
            
            if (_style != -1)
            {
                var _colour = make_colour_rgb(_theme[$ _themeFields[_i]][0], _theme[$ _themeFields[_i]][1], _theme[$ _themeFields[_i]][2]);
                ImGuiSetStyleColor(_style, _colour, _theme[$ _themeFields[_i]][3] / 255);
                _i++;
                continue;
            }
            
            _i++;
        }
        
        if (variable_struct_exists(_theme, "Icons"))
        {
            var _icons = _theme[$ "Icons"];
            var _iconNames = variable_struct_get_names(_icons);
            
            repeat (array_length(_iconNames))
            {
                var _iconName = array_pop(_iconNames);
                
                if (is_struct(_icons[$ _iconName]))
                {
                    var _iconCount = _icons[$ _iconName][$ "count"];
                    
                    var _iconPath = _theme[$ "directory"] + "icons/" + _icons[$ _iconName][$ "file"];
                    __icons[$ _iconName] = sprite_add(_iconPath, _iconCount, false, false, 0, 0);
                }
                else
                {
                    var _iconPath = _theme[$ "directory"] + "icons/" + _icons[$ _iconName];
                    
                    if (file_exists(_iconPath) && StashFilenameExt(_iconPath) == ".png")
                    {
                        __icons[$ _iconName] = sprite_add(_iconPath, 0, false, false, 0, 0);
                    }
                }
            }
        }
        
        __themeFont = _theme[$ "font"];
        
        if (variable_struct_exists(_theme, "Bg"))
        {
            if (is_array(_theme[$ "Bg"]) && array_length(_theme[$ "Bg"]) >= 3)
            {
                __backgroundColor = make_color_rgb(_theme[$ "Bg"][0], _theme[$ "Bg"][1], _theme[$ "Bg"][2])
            }
        }
        
        if (variable_struct_exists(_theme, "TitleBar"))
        {
            if(_theme[$ "TitleBar"] == "Light")
            {
                PaneTitleBarSetLight();
            }
            else
            {
                PaneTitleBarSetDark();
            }
        }
    }
}