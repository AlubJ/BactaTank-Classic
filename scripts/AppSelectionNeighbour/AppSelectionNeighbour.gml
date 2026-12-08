// Feather disable all

function AppSelectionNeighbour(_type)
{
    return method({ type: _type }, function (_index)
    {
        var _count = AppResourceGetCount(type);
        
        return (_count > 0) ? $"model:{type}:{min(_index, _count - 1)}" : "";
    });
}