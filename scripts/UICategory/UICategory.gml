// Feather disable all

function UICategory(_name, _body, _open = false, _labelWidth = 170)
{
    if (!ImGuiTreeNodeEx(_name, _open ? ImGuiTreeNodeFlags.DefaultOpen : ImGuiTreeNodeFlags.None))
    {
        return false;
    }
    
    ImGuiPushID(_name);
    UIFormBegin(_labelWidth);
    
    _body();
    
    UIFormEnd();
    ImGuiPopID();
    ImGuiTreePop();
    ImGuiSpacing();
    
    return true;
}