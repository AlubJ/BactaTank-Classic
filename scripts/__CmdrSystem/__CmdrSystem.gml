// Feather disable all
__CmdrSystem()

function __CmdrSystem()
{
    static _system = undefined;
    if (_system != undefined) return _system;
    
    _system = {  };
    with (_system)
    {
        __commands = {  };
        
        __history = [  ];
        __position = 0;
        __nextId = 1;
        
        __task = undefined;
        __taskStartHandler = undefined;
        __taskEndHandler = undefined;
        
        __CmdrTrace($"Welcome to Cmdr by Alun Jones. This is version {CMDR_VERSION} {CMDR_DATE}");
        
        time_source_start(time_source_create(time_source_game, 1, time_source_units_frames, function () {
            __CmdrTick();
        }, [  ], -1));
        
        CmdrCommandAdd("edit.undo", function () { CmdrUndo(); }, { enabled: function () { return CmdrUndoEnabled(); } });
        CmdrCommandAdd("edit.redo", function () { CmdrRedo(); }, { enabled: function () { return CmdrRedoEnabled(); } });
    }
    
    return _system;
}