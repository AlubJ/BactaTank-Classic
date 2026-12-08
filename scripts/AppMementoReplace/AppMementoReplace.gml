// Feather disable all

function AppMementoReplace(_replace, _item, _select, _release = undefined)
{
    var _memento = {
        replace: _replace,
        held: _item,
        select: _select,
        release: _release,
        swap: function ()
        {
            held = replace(held);
            AppSelectionSet(__AppSelectionResolve(select));
        },
        destroy: function ()
        {
            if (release != undefined)
            {
                release(held);
            }
        },
    };
    
    _memento.swap();
    return _memento;
}