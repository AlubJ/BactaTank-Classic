///
/// Add a tab to the debug window
///
function AppDebugSourceAdd(_name, _render)
{
    static _system = __AppSystem();
    
    array_push(_system.__debugSources, { name: _name, render: _render });
}