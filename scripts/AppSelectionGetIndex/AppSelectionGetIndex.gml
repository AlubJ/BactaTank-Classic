// Feather disable all

function AppSelectionGetIndex()
{
    static _system = __AppSystem();
    
    with (_system)
    {
        if (__selectedItem == "")
        {
            return -1;
        }
        
        return real(string_copy(__selectedItem, string_last_pos(":", __selectedItem) + 1, string_length(__selectedItem) - string_last_pos(":", __selectedItem)));
    }
}