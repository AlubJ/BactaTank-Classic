function AppHistoryWindow() : UIWindow("window.history", "History", false) constructor
{
    size = [ 320, 400 ];
    
    __lastPosition = -1;
    
    static render = function (_width, _height)
    {
        if (!BactaModelIsOpen())
        {
            ImGuiText("There is no model currently open.");
            return;
        }
        
        var _count = CmdrHistoryGetCount();
        var _position = CmdrHistoryGetPosition();
        var _busy = CmdrTaskIsRunning();
        var _footer = ImGuiGetFrameHeightWithSpacing();
        
        if (ImGuiBeginChild("History", -1, -_footer, ImGuiChildFlags.Border))
        {
            ImGuiBeginDisabled(_busy);
            
            if (ImGuiSelectable("Start##history", _position == 0))
            {
                CmdrHistoryGoto(0);
            }
            
            var _i = 0;
            repeat (_count)
            {
                var _entry = CmdrHistoryGet(_i);
                var _undone = (_i >= _position);
                
                if (_undone)
                {
                    ImGuiPushStyleColor(ImGuiCol.Text, ImGuiGetStyleColor(ImGuiCol.TextDisabled), 1);
                }
                
                if (ImGuiSelectable($"{AppHistoryLabel(_entry)}##history{_entry.id}", _i == _position - 1))
                {
                    CmdrHistoryGoto(_i + 1);
                }
                
                if (_undone)
                {
                    ImGuiPopStyleColor();
                }
                
                if (_position != __lastPosition && _i == _position - 1)
                {
                    ImGuiSetScrollHereY();
                }
                
                _i++;
            }
            
            ImGuiEndDisabled();
        }
        
        ImGuiEndChild();
        
        __lastPosition = _position;
        
        ImGuiBeginDisabled(_busy || _count == 0);
        
        if (ImGuiButton("Clear History"))
        {
            UIConfirm("Clear History", "Are you sure you want to clear the undo history?", function ()
            {
                CmdrHistoryClear();
            }, undefined, "Clear");
        }
        
        ImGuiEndDisabled();
        
        ImGuiSameLine();
        ImGuiTextDisabled($"{_position} / {_count}");
    }
}