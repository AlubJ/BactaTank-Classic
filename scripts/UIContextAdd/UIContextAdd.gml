// Feather disable all

///
/// Add a new context
///
/// @param {String} name The name of the context
function UIContextAdd(_name)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__contexts, _name))
        {
            __contexts[$ _name] = {
                name: _name,
                windows: [  ],
                menuBar: undefined,
                windowsByUid: {  },
                layout: undefined,
                layoutChecked: false,
                layoutReset: false,
            };
        }
    }
}