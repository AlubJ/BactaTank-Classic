// Feather disable all

function BactaGameModel(_name = "") constructor
{
    name = _name;
    entries = [  ];
    
    static Clone = function()
    {
        var _clone = new BactaGameModel(name);
        
        var _e = 0;
        repeat (array_length(entries))
        {
            array_push(_clone.entries, entries[_e].Clone());
            _e++;
        }
        
        return _clone;
    }
}

function BactaGameModelEntry(_mesh = -1, _material = -1) constructor
{
    mesh = _mesh;
    material = _material;
    
    static Clone = function()
    {
        return new BactaGameModelEntry(mesh, material);
    }
}