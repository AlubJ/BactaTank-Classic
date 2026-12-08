// Feather disable all

function AppSelectionGetContext()
{
    static _system = __AppSystem();
    
    with (_system)
    {
        if (__selectedItem == "")
        {
            return "";
        }
        
        return string_copy(__selectedItem, 1, string_pos(":", __selectedItem) - 1);
    }
}