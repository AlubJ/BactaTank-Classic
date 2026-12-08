function AppTimelineWindow() : UIWindow("window.timeline", "Timeline") constructor
{
    __shortcutScope = "window.timeline";
    __scrubbing = false;
    __wasPlaying = false;
    __startX = 0;
    
    static render = function (_width, _height)
    {
        static _buttonWidth = 16;
        static _buttonSpacing = 4;
        static _recordSpacing = 12;
        static _frameCounterWidth = 100;
        static _sampleRateWidth = 100;
        
        var _active = AppPreviewGetActive();
        var _length = AppPreviewGetLength();
        
        __startX = ImGuiGetCursorPosX();
        
        // Header
        __TrackCombo("##animation", "animation", (_active != undefined) ? _active.animation : undefined);
        ImGuiSameLine(0, 4);
        __TrackCombo("##blend", "blend", (_active != undefined) ? _active.blend : undefined);
        
        var _groupWidth = _buttonWidth * 5 + _buttonSpacing * 3 + _recordSpacing;
        
        ImGuiSameLine(__startX + (_width - _groupWidth) * 0.5);
        ImGuiBeginDisabled(_active == undefined);
        
        if (UIIconButton("previous", "icon.step.back", "Step backwards by one frame" + AppBindTooltip("preview.frame.previous")))
        {
            CmdrCommandRun("preview.frame.previous");
        }
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (UIIconButton("playpause", AppPreviewIsPlaying() ? "icon.pause" : "icon.play", "Play and pause the animation preview" + AppBindTooltip("preview.play.toggle")))
        {
            CmdrCommandRun("preview.play.toggle");
        }
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (UIIconButton("stop", "icon.stop", "Stop the animation preview" + AppBindTooltip("preview.stop")))
        {
            CmdrCommandRun("preview.stop");
        }
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (UIIconButton("next", "icon.step.forward", "Step forwards by one frame" + AppBindTooltip("preview.frame.next")))
        {
            CmdrCommandRun("preview.frame.next");
        }
        
        ImGuiSameLine(0, _recordSpacing);
        
        if (UIIconButton("record", "icon.record", "Record the animation" + AppBindTooltip("preview.record")))
        {
            CmdrCommandRun("preview.record");
        }
        
        ImGuiEndDisabled();
        
        
        ImGuiSameLine(__startX + _width - _frameCounterWidth - _sampleRateWidth - 4);
        ImGuiSetNextItemWidth(_sampleRateWidth);
        
        var _fps = ImGuiSliderInt("##sampleRate", AppPreviewGetFps(), 1, 60, "%d fps");
        
        if (_fps != AppPreviewGetFps())
        {
            AppPreviewSetFps(_fps);
        }
        
        if (ImGuiIsItemHovered() && ImGuiIsMouseDoubleClicked(ImGuiMouseButton.Left))
        {
            AppPreviewSetFps(APP_PREVIEW_GAME_FPS);
        }
        
        ImGuiSameLine(0, 4);
        ImGuiBeginDisabled(true);
        ImGuiButton($"Frame {floor(AppPreviewGetFrame())} / {max(0, _length - 1)}", _frameCounterWidth);
        ImGuiEndDisabled();
        
        ImGuiSpacing();
        
        if (ImGuiBeginChild("Timeline", 0, 0, ImGuiChildFlags.Border, ImGuiWindowFlags.NoScrollbar | ImGuiWindowFlags.NoScrollWithMouse))
        {
            var _animationLength = (_active != undefined && _active.animation != undefined) ? _active.animation.playbackFrameCount : 0;
            var _blendLength = (_active != undefined && _active.blend != undefined) ? _active.blend.frameCount : 0;
            
            var _trackHeight = max(ImGuiGetFrameHeight(), floor((ImGuiGetContentRegionAvailY() - 4) * 0.5));
            
            __Track("Animation", _animationLength, _length, _trackHeight);
            __Track("Blend", _blendLength, _length, _trackHeight);
            
            if (__scrubbing && !ImGuiIsMouseDown(ImGuiMouseButton.Left))
            {
                __scrubbing = false;
                AppPreviewSetPlaying(__wasPlaying);
            }
        }
        
        ImGuiEndChild();
    }
    
    static __Track = function (_label, _trackLength, _length, _height)
    {
        static _labelWidth = 80;
        
        var _list = ImGuiGetWindowDrawList();
        var _x0 = ImGuiGetCursorScreenPosX();
        var _y1 = ImGuiGetCursorScreenPosY();
        var _y2 = _y1 + _height;
        
        ImGuiDrawListAddText(_list, _x0, _y1 + (_height - ImGuiGetTextLineHeight()) * 0.5, _label, ImGuiGetStyleColor(ImGuiCol.Text));
        ImGuiDummy(_labelWidth, _height);
        ImGuiSameLine(0, 0);
        
        var _x1 = ImGuiGetCursorScreenPosX();
        var _w = max(1, ImGuiGetContentRegionAvailX());
        var _x2 = _x1 + _w;
        
        ImGuiInvisibleButton(_label, _w, _height);
        
        if (ImGuiIsItemActive() && _length > 1)
        {
            if (!__scrubbing)
            {
                __scrubbing = true;
                __wasPlaying = AppPreviewIsPlaying();
                AppPreviewSetPlaying(false);
            }
            
            AppPreviewSetFrame(clamp((ImGuiGetMousePosX() - _x1) / _w, 0, 1) * (_length - 1));
        }
        
        ImGuiDrawListAddRectFilled(_list, _x1, _y1, _x2, _y2, ImGuiGetStyleColor(ImGuiCol.FrameBg), 3);
        
        if (_trackLength > 1 && _length > 1)
        {
            var _end = _x1 + _w * min(1, (_trackLength - 1) / (_length - 1));
            ImGuiDrawListAddRectFilled(_list, _x1, _y1 + 4, _end, _y2 - 4, ImGuiGetStyleColor(ImGuiCol.FrameBgActive), 2);
        }
        
        if (_length > 1 && !AppPreviewIsStopped())
        {
            var _x = _x1 + _w * (AppPreviewGetFrame() / (_length - 1));
            ImGuiDrawListAddLine(_list, _x, _y1, _x, _y2, ImGuiGetStyleColor(ImGuiCol.SliderGrabActive), 2);
        }
    }
    
    static __TrackCombo = function (_id, _field, _current)
    {
        static _comboWidth = 100;
        
        var _entries = AppPreviewGetEntries();
        var _preview = (_field == "animation") ? "No animation" : "No blend";
        
        var _i = 0;
        repeat (array_length(_entries))
        {
            if (_current != undefined && _entries[_i][$ _field] == _current)
            {
                _preview = _entries[_i].name;
                break;
            }
            
            _i++;
        }
        
        ImGuiSetNextItemWidth(_comboWidth);
        
        if (!ImGuiBeginCombo(_id, _preview, ImGuiComboFlags.None))
        {
            return;
        }
        
        var _picked = false;
        var _value = undefined;
        
        if (ImGuiSelectable((_field == "animation") ? "No animation" : "No blend", _current == undefined))
        {
            _picked = true;
        }
        
        _i = 0;
        repeat (array_length(_entries))
        {
            var _option = _entries[_i][$ _field];
            
            if (_option != undefined)
            {
                ImGuiPushID(_i);
                
                if (ImGuiSelectable(_entries[_i].name, _option == _current))
                {
                    _picked = true;
                    _value = _option;
                }
                
                ImGuiPopID();
            }
            
            _i++;
        }
        
        ImGuiEndCombo();
        
        if (_picked)
        {
            if (_field == "animation")
            {
                AppPreviewSetAnimation(_value);
            }
            else
            {
                AppPreviewSetBlend(_value);
            }
        }
    }
}