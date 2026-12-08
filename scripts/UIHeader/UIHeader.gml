// Feather disable all

///
/// Header
///
/// @param {String} text
/// @param {Id.Alignment} alignment
function UIHeader(_text, _alignment = fa_left)
{
    if (_alignment == fa_center)
    {
        UIAlignCenter(ImGuiCalcTextWidth(_text));
    }
    else if (_alignment == fa_right)
    {
        UIAlignRight(ImGuiCalcTextWidth(_text));
    }
    
    ImGuiText(_text);
    ImGuiSpacing();
    ImGuiSeparator();
    ImGuiSpacing();
}