// Feather disable all

function AppBindTooltip(_name, _scope = "global")
{
    var _bind = CutterBindGet(_name, _scope);
    
    return (_bind != "") ? $" ({_bind})" : "";
}