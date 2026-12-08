// Feather disable all

function UIViewport(_surfaces = undefined, _width = 0, _height = 0, _into = undefined)
{
    var _w = max(1, floor((_width > 0) ? _width : ImGuiGetContentRegionAvailX()));
    var _h = max(1, floor((_height > 0) ? _height : ImGuiGetContentRegionAvailY()));
    
    var _startX = ImGuiGetCursorPosX();
    var _startY = ImGuiGetCursorPosY();
    var _screenX = ImGuiGetCursorScreenPosX();
    var _screenY = ImGuiGetCursorScreenPosY();
    
    ImGuiInvisibleButton("##viewport", _w, _h, ImGuiButtonFlags.MouseButtonLeft | ImGuiButtonFlags.MouseButtonRight | ImGuiButtonFlags.MouseButtonMiddle);
    
    var _hovered = ImGuiIsItemHovered();
    var _active = ImGuiIsItemActive();
    var _pressed = ImGuiIsItemActivated();
    var _released = ImGuiIsItemDeactivated();
    
    var _button = -1;
    var _dx = 0;
    var _dy = 0;
    
    if (_active)
    {
        if (ImGuiIsMouseDown(ImGuiMouseButton.Left))
        {
            _button = ImGuiMouseButton.Left;
        }
        else if (ImGuiIsMouseDown(ImGuiMouseButton.Right))
        {
            _button = ImGuiMouseButton.Right;
        }
        else if (ImGuiIsMouseDown(ImGuiMouseButton.Middle))
        {
            _button = ImGuiMouseButton.Middle;
        }
        
        if (_button != -1)
        {
            _dx = ImGuiGetMouseDragDeltaX(_button, 0);
            _dy = ImGuiGetMouseDragDeltaY(_button, 0);
            ImGuiResetMouseDragDelta(_button);
        }
    }
    
    if (is_array(_surfaces))
    {
        var _i = 0;
        repeat (array_length(_surfaces))
        {
            __UIViewportSurface(_surfaces[_i], _startX, _startY, _w, _h);
            _i++;
        }
    }
    else if (_surfaces != undefined)
    {
        __UIViewportSurface(_surfaces, _startX, _startY, _w, _h);
    }
    
    var _result = _into ?? {  };
    
    _result.hovered = _hovered;
    _result.active = _active;
    _result.pressed = _pressed;
    _result.released = _released;
    _result.button = _button;
    _result.x = ImGuiGetMousePosX() - _screenX;
    _result.y = ImGuiGetMousePosY() - _screenY;
    _result.width = _w;
    _result.height = _h;
    _result.dx = _dx;
    _result.dy = _dy;
    _result.wheel = _hovered ? (mouse_wheel_up() - mouse_wheel_down()) : 0;
    
    return _result;
}

function __UIViewportSurface(_surface, _x, _y, _width, _height)
{
    if (surface_exists(_surface))
    {
        ImGuiSetCursorPos(_x, _y);
        ImGuiSurface(_surface, c_white, 1, _width, _height);
    }
}