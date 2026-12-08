// Feather disable all

function __UITreeState()
{
    static _state = {
        group: undefined,
        itemHeight: 0,
        reorder: undefined,
        dragGroup: undefined,
        dragIndex: -1,
        dragTarget: -1,
        dragTargetFrame: -1,
        allowDrag: false,
        rightClicked: false,
        current: undefined,
        dropTop: 0,
        dropInsert: -1,
        dropLineY: 0,
        
        result: {
            reorder: undefined,
            rightClicked: false,
        }
    };
    
    return _state;
}