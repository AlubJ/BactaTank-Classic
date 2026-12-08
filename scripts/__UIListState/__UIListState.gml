// Feather disable all

function __UIListState()
{
    static _state = {
        list: undefined,
        index: -1,
        reorder: undefined,
        removed: -1,
        dragList: undefined,
        dragIndex: -1,
        dragTarget: -1,
        dragTargetFrame: -1,
        label: "ERROR!!",
        enabled: false,
        result: { reorder: undefined, removed: -1, added: false },
    };
    
    return _state;
}