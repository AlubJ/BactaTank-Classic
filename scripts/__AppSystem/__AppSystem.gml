// Feather disable all

function __AppSystem()
{
    static _system = undefined;
    if (_system != undefined) return _system;
    
    _system = {  };
    with (_system)
    {
        __selectedItem = ""; // focussed item
        __selectedIndices = [  ]; // all the selected indices. can only multi-select one type of resource
        __selectionAnchor = -1; // shift click range start
        
        __selectionHistory = [  ];
        __selectionHistoryIndex = -1;
        
        __captionSerial = 0;
        __captionPath = undefined;
        __captionDirty = false;
        
        __recentFiles = [  ];
        __templates = [  ];
        
        __debugSources = [  ];
        
        time_source_start(time_source_create(time_source_game, time_source_units_frames, 1, function() { __AppTick(); }, [  ], -1));
    }
    
    return _system;
}