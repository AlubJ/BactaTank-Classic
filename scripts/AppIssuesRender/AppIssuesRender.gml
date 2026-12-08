function AppIssuesRender(_targets)
{
    static _labels = [ "Note", "Problem", "Error" ];
    static _colours = [ make_colour_rgb(160, 160, 160), make_colour_rgb(255, 176, 64), make_colour_rgb(255, 96, 96) ];
    
    var _issues = AppIssuesGet();
    var _shown = 0;
    
    var _i = 0;
    repeat (array_length(_issues))
    {
        var _issue = _issues[_i];
        
        if (array_contains(_targets, _issue.target))
        {
            ImGuiPushStyleColor(ImGuiCol.Text, _colours[_issue.severity], 1);
            ImGuiTextWrapped($"{_labels[_issue.severity]}: {_issue.message}");
            ImGuiPopStyleColor();
            
            _shown++;
        }
        
        _i++;
    }
    
    if (_shown == 0)
    {
        ImGuiTextDisabled("No issues.");
    }
}