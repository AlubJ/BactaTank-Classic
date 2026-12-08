/// @ignore
function __AppDebugLog()
{
    static _filter = "";
    
    ImGuiSetNextItemWidth(ImGuiGetContentRegionAvailX() - 110);
    _filter = ImGuiInputTextWithHint("##logFilter", "Filter", _filter);
    
    ImGuiSameLine();
    var _copy = ImGuiButton("Copy");
    
    ImGuiSameLine();
    
    if (ImGuiButton("Clear"))
    {
        LaunchLogClearHistory();
    }
    
    var _lines = LaunchLogGetHistory();
    var _search = string_lower(_filter);
    var _copied = "";
    
    if (ImGuiBeginChild("##logLines", 0, 0, ImGuiChildFlags.Border))
    {
        var _i = 0;
        repeat (array_length(_lines))
        {
            var _line = _lines[_i];
            
            if (_search == "" || string_pos(_search, _line.search) > 0)
            {
                ImGuiTextDisabled(string_format(_line.time / 1000, 0, 2));
                ImGuiSameLine();
                ImGuiTextUnformatted(_line.text);
                
                if (_copy)
                {
                    _copied += _line.text + "\n";
                }
            }
            
            _i++;
        }
        
        if (ImGuiGetScrollY() >= ImGuiGetScrollMaxY())
        {
            ImGuiSetScrollHereY(1);
        }
    }
    
    ImGuiEndChild();
    
    if (_copy)
    {
        clipboard_set_text(_copied);
    }
}