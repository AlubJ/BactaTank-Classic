// Feather disable all

/// @ignore
function __AppPreviewRead(_path)
{
    static _system = __AppPreviewSystem();
    
    var _extension = string_lower(filename_ext(_path));
    
    if (_extension != ".an3" && _extension != ".bsa")
    {
        throw { message: "It isn't an .an3 or .bsa file." };
    }
    
    var _loaded = (_extension == ".an3") ? BactaAnimationLoad(_path) : BactaShapeAnimationLoad(_path);
    var _name = __AppPreviewName(_path);
    var _entry = undefined;
    
    var _i = 0;
    repeat (array_length(_system.__entries))
    {
        if (_system.__entries[_i].name == _name)
        {
            _entry = _system.__entries[_i];
            break;
        }
        
        _i++;
    }
    
    if (_entry == undefined)
    {
        _entry = { name: _name, animation: undefined, blend: undefined };
        array_push(_system.__entries, _entry);
    }
    
    if (_extension == ".an3")
    {
        _entry.animation = _loaded;
    }
    else
    {
        _entry.blend = _loaded;
    }
}