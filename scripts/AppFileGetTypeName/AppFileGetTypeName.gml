// Feather disable all

function AppFileGetTypeName(_path)
{
    switch (string_lower(filename_ext(_path)))
    {
        case ".ghg":
            return "Game Model";
        
        case ".gsc":
            return "Game Scene";
        
        case ".bmodel":
            return "BactaTank Model";
    }
    
    return "File";
}