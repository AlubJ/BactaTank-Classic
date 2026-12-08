// Feather disable all

function UIDependentBegin(_enabled, _indent = 12)
{
    ImGuiIndent(_indent);
    ImGuiBeginDisabled(!_enabled);
}