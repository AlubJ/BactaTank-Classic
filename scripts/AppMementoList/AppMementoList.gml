// Feather disable all

function AppMementoList(_remove, _restore, _index, _item, _selectPresent, _selectAbsent, _release = undefined)
{
    var _memento = {
        remove: _remove,
        restore: _restore,
        index: _index,
        record: (_item != undefined) ? { index: _index, item: _item, refs: [  ] } : undefined,
        present: (_item == undefined),
        selectPresent: _selectPresent,
        selectAbsent: _selectAbsent,
        release: _release,
        swap: function ()
        {
            if (present)
            {
                record = remove(index);
            }
            else
            {
                index = restore(record);
            }
            
            present = !present;
            
            AppSelectionHistoryClear();
            AppSelectionSet(__AppSelectionResolve(present ? selectPresent : selectAbsent, index));
        },
        destroy: function ()
        {
            if (!present && release != undefined)
            {
                release(record.item);
            }
        },
    };
    
    _memento.swap();
    return _memento;
}