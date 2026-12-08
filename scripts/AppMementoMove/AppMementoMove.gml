// Feather disable all

function AppMementoMove(_move, _from, _to, _select)
{
    var _memento = {
        move: _move,
        from: _from,
        to: _to,
        select: _select,
        swap: function ()
        {
            move(from, to);
            
            AppSelectionHistoryClear();
            AppSelectionSet(__AppSelectionResolve(select, to));
            
            var _temp = from;
            from = to;
            to = _temp;
        },
    };
    
    _memento.swap();
    return _memento;
}