// Feather disable all

function AppSelectionGetType()
{
    static _system = __AppSystem();
    
    with (_system)
    {
        if (__selectedItem == "")
        {
            return "";
        }
        
        return string_copy(__selectedItem, string_pos(":", __selectedItem) + 1, string_last_pos(":", __selectedItem) - string_pos(":", __selectedItem) - 1);
    }
}